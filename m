From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslogng: 4.12.0 -> 4.13.1
Date: Sat, 19 Dec 2026 13:57:31 +0000
Message-ID: <604666.patch.d4526c6ab2a0@nixpkgs.nixlore.dev>
In-Reply-To: <604666@nixpkgs.nixlore.dev>
References: <604666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604666/commits/d4526c6ab2a0b99e1a26a84a52a7e9c9df58af71
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8efc620199d33615be6794822e4c144b814b9acb)
---
 pkgs/by-name/sy/syslogng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syslogng/package.nix b/pkgs/by-name/sy/syslogng/package.nix
index 0184592d2a6e..07171b20101f 100644
--- a/pkgs/by-name/sy/syslogng/package.nix
+++ b/pkgs/by-name/sy/syslogng/package.nix
@@ -66,13 +66,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "syslog-ng";
-  version = "4.12.0";
+  version = "4.13.1";
 
   src = fetchFromGitHub {
     owner = "syslog-ng";
     repo = "syslog-ng";
     tag = "syslog-ng-${finalAttrs.version}";
-    hash = "sha256-89v0Ape6FZVYePb+wjy0RO+NOyzluQNJliexM04li3Y=";
+    hash = "sha256-BvW2NcFOcVSkPJLmCZKm3Eo4BtkfokaDRMBD31A0vJI=";
     fetchSubmodules = true;
   };
   nativeBuildInputs = [
