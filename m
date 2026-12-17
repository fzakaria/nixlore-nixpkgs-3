From: "Filip Jani" <54062667+fifal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] craft-i18n: 0-unstable-2026-11-11 -> 0-unstable-2026-12-09
Date: Thu, 17 Dec 2026 17:34:58 +0000
Message-ID: <603858.patch.76cbdd3a0eaf@nixpkgs.nixlore.dev>
In-Reply-To: <603858@nixpkgs.nixlore.dev>
References: <603858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603858/commits/76cbdd3a0eaf9ee361764547dc2f8181fed4ba55
X-GitHub-Login: fifal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/craft-i18n/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/craft-i18n/package.nix b/pkgs/by-name/cr/craft-i18n/package.nix
index c7cb7558b759..fc47cac0e962 100644
--- a/pkgs/by-name/cr/craft-i18n/package.nix
+++ b/pkgs/by-name/cr/craft-i18n/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "craft-i18n";
-  version = "0-unstable-2026-11-11";
+  version = "0-unstable-2026-12-09";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -14,8 +14,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "craft-i18n";
-    rev = "74e77706491d260c868bec6df686f92b90baae38";
-    hash = "sha256-DdiTpSIguH9XU5TdonpqB/CLvtpX6Bt10Sub4DL2AMs=";
+    rev = "02f5956811881daad9ea25c87501671b1e140a97";
+    hash = "sha256-MjNf1dHIN4O6XhiqqzZd+hZG64CJPTJn7jluCg1xYdE=";
   };
 
   installPhase = ''
