From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-rbw-wayland: 1.7.0 -> 2.0.0
Date: Mon, 28 Dec 2026 20:41:58 +0000
Message-ID: <608656.patch.a8bae1386145@nixpkgs.nixlore.dev>
In-Reply-To: <608656@nixpkgs.nixlore.dev>
References: <608656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608656/commits/a8bae1386145a24c0715a1e1d879e8c2a4c73dee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-rbw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-rbw/package.nix b/pkgs/by-name/ro/rofi-rbw/package.nix
index 182704222f27..22bbec3cf2c5 100644
--- a/pkgs/by-name/ro/rofi-rbw/package.nix
+++ b/pkgs/by-name/ro/rofi-rbw/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rofi-rbw";
-  version = "1.7.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fdw";
     repo = "rofi-rbw";
     tag = finalAttrs.version;
-    hash = "sha256-ynOvp6BSK20hW1wZmYBRFTtCYSrZecJhRPcovLTG6d4=";
+    hash = "sha256-9HYn4zg2YxzGSejfJf4b8eqd2uoZzrJufnLqcv5htSI=";
   };
 
   build-system = [
