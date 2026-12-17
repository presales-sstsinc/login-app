# Flutter login demo

One login screen built with Flutter. The fields have no ID on purpose, so they
are as hard to locate as the ones in `com.ono.click_dev`.

Login: `demo@example.com` / `Demo@123` (made up, nothing leaves the device)

| | |
|---|---|
| Android package | `com.example.flutter_login_demo` |
| Android activity | `com.example.flutter_login_demo.MainActivity` |
| iOS bundle ID | `com.example.flutterLoginDemo` (changes if re-signed under another ID) |

## Get the APK and IPA

1. On GitHub, create a new empty repository.
2. Click **uploading an existing file**, drag in everything inside this folder
   (including the `.github` folder), then click **Commit changes**.
3. Open the **Actions** tab and wait for the **Build APK and IPA** run.
4. Open the run and download **LoginDemo-apk** and **LoginDemo-ipa** from
   **Artifacts**. Each is a zip holding the file.

The IPA is unsigned. Upload it to pCloudy and run **Resign** before installing.

## Android XPaths

    Email     //android.view.View[@content-desc='Email *']/following-sibling::android.view.View[1]/android.widget.EditText
    Password  //android.view.View[@content-desc='Password *']/following-sibling::android.view.View[1]/android.widget.EditText
    Login     //android.widget.Button[@content-desc='Login']
    Success   //android.view.View[@content-desc='Login successful']
    Error     //android.view.View[@content-desc='Invalid email or password']
    Focused   //android.widget.EditText[@focused='true']

Check them once in Appium Inspector. iOS uses different element types
(`XCUIElementType...`), so copy those from Inspector.

To change the Flutter version, edit `FLUTTER_VERSION` in
`.github/workflows/build.yml`.
