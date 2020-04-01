From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emulateApp: document $NIX_ANDROID_EMULATOR_FLAGS
Date: Wed, 01 Apr 2020 23:20:54 +0000
Message-ID: <84047.patch.a1704db04e9d@nixpkgs.nixlore.dev>
In-Reply-To: <84047@nixpkgs.nixlore.dev>
References: <84047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84047/commits/a1704db04e9dff14be2029c50d67a8495cfedc42
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/android.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
index d76b590ede30..23547085b387 100644
--- a/doc/languages-frameworks/android.section.md
+++ b/doc/languages-frameworks/android.section.md
@@ -191,6 +191,8 @@ androidenv.emulateApp {
 }
 ```
 
+Additional flags may be applied to the Android SDK's emulator through the runtime environment variable `$NIX_ANDROID_EMULATOR_FLAGS`.
+
 It is also possible to specify an APK to deploy inside the emulator
 and the package and activity names to launch it:
 
