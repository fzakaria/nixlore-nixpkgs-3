From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: 1.12.1 -> 1.13.1
Date: Thu, 31 Dec 2026 17:05:15 +0000
Message-ID: <609900.patch.5ab71a901fb0@nixpkgs.nixlore.dev>
In-Reply-To: <609900@nixpkgs.nixlore.dev>
References: <609900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609900/commits/5ab71a901fb07f8c53b4349b9667396074eb68f7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://mesonbuild.com/Release-notes-for-1-13-0.html
diff: https://github.com/mesonbuild/meson/compare/1.12.1...1.13.1
---
 pkgs/by-name/me/meson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index c80fd6c6b5f9..83ebd8009bb6 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -17,14 +17,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "meson";
-  version = "1.12.1";
+  version = "1.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mesonbuild";
     repo = "meson";
     tag = finalAttrs.version;
-    hash = "sha256-cQphgkEWNpjjs7DuV5+6KGDhsmQ4x09cH+FU0lfoB0Y=";
+    hash = "sha256-uB6uq60wu5wmpmK11GLTgl95kHJRvHmJ0bqXKy/MqKI=";
   };
 
   patches = [
