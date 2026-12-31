From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.statistics: 2.1.4 -> 2.1.5
Date: Thu, 31 Dec 2026 09:46:35 +0000
Message-ID: <609761.patch.c05b3b98c99a@nixpkgs.nixlore.dev>
In-Reply-To: <609761@nixpkgs.nixlore.dev>
References: <609761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609761/commits/c05b3b98c99ad1bb54e6a0468138fba4440011f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/statistics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/statistics/default.nix b/pkgs/development/octave-modules/statistics/default.nix
index a2503b3c9a70..00ed0dd320a1 100644
--- a/pkgs/development/octave-modules/statistics/default.nix
+++ b/pkgs/development/octave-modules/statistics/default.nix
@@ -11,13 +11,13 @@
 
 buildOctavePackage rec {
   pname = "statistics";
-  version = "2.1.4";
+  version = "2.1.5";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "statistics";
     tag = "release-${version}";
-    hash = "sha256-+YaY24fCO0LrzWcZjmFfCESyCKu1JvwWoDmqlOjnnhA=";
+    hash = "sha256-z632tlrt/Z0orReh28wypOo2jwFS5/EVwgFN1j4gIuk=";
   };
 
   requiredOctavePackages = [
