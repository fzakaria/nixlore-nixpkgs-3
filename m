From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hyprscreenshot: 0.1.0 -> 0.1.1
Date: Sat, 26 Dec 2026 15:03:03 +0000
Message-ID: <607666.patch.502942b70f1b@nixpkgs.nixlore.dev>
In-Reply-To: <607666@nixpkgs.nixlore.dev>
References: <607666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607666/commits/502942b70f1bb691902ff27de25a7bb86abf9e09
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprscreenshot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprscreenshot/package.nix b/pkgs/by-name/hy/hyprscreenshot/package.nix
index bf67bc87c93c..1bfa8989f96b 100644
--- a/pkgs/by-name/hy/hyprscreenshot/package.nix
+++ b/pkgs/by-name/hy/hyprscreenshot/package.nix
@@ -27,14 +27,14 @@ in
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprscreenshot";
-  version = "0.1.0";
+  version = "0.1.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprscreenshot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EuAXaDaZKIhgbDkSTRe5HjBANTQlgZPzIkAJ7zqvdDE=";
+    hash = "sha256-tBQCaDBSXYaR/yCD2dV+55LHEvevulH0VcyAKAs5BOU=";
   };
 
   # Allow running tests in Release builds.
