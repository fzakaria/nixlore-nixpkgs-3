From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] gyp: use Chromium googlesource homepage
Date: Tue, 29 Dec 2026 04:37:53 +0000
Message-ID: <608802.patch.cba4f12aabd8@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/cba4f12aabd8f0790add272db2d09e3e1b45b677
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/python-modules/gyp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gyp/default.nix b/pkgs/development/python-modules/gyp/default.nix
index 9d7fe03783d8..cc57da1c399b 100644
--- a/pkgs/development/python-modules/gyp/default.nix
+++ b/pkgs/development/python-modules/gyp/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage {
   meta = {
     description = "Tool to generate native build files";
     mainProgram = "gyp";
-    homepage = "https://gyp.gsrc.io";
+    homepage = "https://chromium.googlesource.com/external/gyp";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
