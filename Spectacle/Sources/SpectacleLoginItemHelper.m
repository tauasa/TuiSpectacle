#import "SpectacleLoginItemHelper.h"

#import <ServiceManagement/ServiceManagement.h>

@implementation SpectacleLoginItemHelper

+ (BOOL)isLoginItemEnabled
{
  return SMAppService.mainAppService.status == SMAppServiceStatusEnabled;
}

+ (void)enableLoginItem
{
  NSError *error;
  if (![SMAppService.mainAppService registerAndReturnError:&error]) {
    NSLog(@"Unable to enable the login item: %@", error.localizedDescription);
  }
}

+ (void)disableLoginItem
{
  NSError *error;
  if (![SMAppService.mainAppService unregisterAndReturnError:&error]) {
    NSLog(@"Unable to disable the login item: %@", error.localizedDescription);
  }
}

@end
