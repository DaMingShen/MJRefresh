//
//  NSBundle+MJRefresh.m
//  MJRefreshExample
//
//  Created by MJ Lee on 16/6/13.
//  Copyright © 2016年 小码哥. All rights reserved.
//

#import "NSBundle+MJRefresh.h"
#import "MJRefreshComponent.h"
#import "MJRefreshConfig.h"

@implementation NSBundle (MJRefresh)
+ (instancetype)mj_refreshBundle
{
    static NSBundle *refreshBundle = nil;
    if (refreshBundle == nil) {
        // 这里不使用mainBundle是为了适配pod 1.x和0.x
        refreshBundle = [NSBundle bundleWithPath:[[NSBundle bundleForClass:[MJRefreshComponent class]] pathForResource:@"MJRefresh" ofType:@"bundle"]];
    }
    return refreshBundle;
}

+ (UIImage *)mj_arrowImage
{
    static UIImage *arrowImage = nil;
    if (arrowImage == nil) {
        arrowImage = [[UIImage imageWithContentsOfFile:[[self mj_refreshBundle] pathForResource:@"arrow@2x" ofType:@"png"]] imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
    }
    return arrowImage;
}

+ (NSString *)mj_localizedStringForKey:(NSString *)key
{
    return [self mj_localizedStringForKey:key value:nil];
}

/**
 项目中用到的语言
 @"zh-Hans"   //.简体
 @"zh-Hant"   //.繁体
 @"en"        //.英语
 @"vi"        //.越南语
 @"th"        //.泰语
 @"hu"        //.匈牙利语
 @"it"        //.意大利语
 @"ru"        //.俄语
 @"fr"        //.法语
 @"pt"        //.葡萄牙语
 @"de"        //.德语
 @"lt"        //.立陶宛语
 @"es"        //.西班牙语
 @"pl"        //.波兰语 Polski pl-CN
 @"he"        //希伯来语
 @"ar"        //阿拉伯语ar-CN
 @"cs"        //.捷克语
 @"nl"        //.荷兰
 @"ko"        //.韩语
 @"uk"        //.乌克兰
 @"el"        //.希腊
 */
+ (NSString *)mj_localizedStringForKey:(NSString *)key value:(NSString *)value
{
    NSString *language = MJRefreshConfig.defaultConfig.languageCode ?: [NSLocale preferredLanguages].firstObject;
    NSBundle *refreshBundle = [self mj_refreshBundle];
    // 匹配带地区的语言代码，找不到匹配资源时使用英语。
    NSArray<NSString *> *preferences = language.length ? @[language, @"en"] : @[@"en"];
    NSString *localization = [NSBundle preferredLocalizationsFromArray:refreshBundle.localizations ?: @[]
                                                       forPreferences:preferences].firstObject ?: @"en";
    NSString *path = [refreshBundle pathForResource:localization ofType:@"lproj"];
    NSBundle *bundle = path ? [NSBundle bundleWithPath:path] : nil;
    return [bundle localizedStringForKey:key value:value table:nil] ?: (value.length ? value : key);
}

@end
