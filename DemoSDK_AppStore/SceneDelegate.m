#import "SceneDelegate.h"
#import "MainViewController.h"
#import "GinSDK.h"

@implementation SceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    
    // Chỉ xử lý scene chính
    if (![scene isKindOfClass:[UIWindowScene class]]) {
        return;
    }
    
    UIWindowScene *windowScene = (UIWindowScene *)scene;
    
    // Tạo window gắn với scene (bắt buộc dùng initWithWindowScene:)
    self.window = [[UIWindow alloc] initWithWindowScene:windowScene];
    
    // Tạo root view controller giống như cũ
    MainViewController *mc = [[MainViewController alloc] initWithNibName:@"MainViewController" bundle:nil];
    self.navigationcontroller = [[UINavigationController alloc] initWithRootViewController:mc];
    self.navigationcontroller.navigationBarHidden = YES;
    
    self.window.rootViewController = self.navigationcontroller;
    [self.window makeKeyAndVisible];
    
    // Xử lý deep link / URL nếu app được mở bằng URL (nếu cần)
    // for (UIOpenURLContext *context in connectionOptions.URLContexts) {
    //     // handle URL
    // }
}

- (void)sceneDidBecomeActive:(UIScene *)scene {
    // Chuyển logic từ applicationDidBecomeActive sang đây nếu cần
    // Ví dụ:
    // [[GinSDK sharedInstance] applicationDidBecomeActive:[UIApplication sharedApplication]];
    // [UIApplication sharedApplication].applicationIconBadgeNumber = 0;
}

- (void)sceneWillResignActive:(UIScene *)scene {
    // Có thể để trống
}

- (void)sceneWillEnterForeground:(UIScene *)scene {
    // Có thể để trống
}

- (void)sceneDidEnterBackground:(UIScene *)scene {
    // Có thể để trống
}

- (void)sceneDidDisconnect:(UIScene *)scene {
    // Release resources của scene nếu cần
}

@end
