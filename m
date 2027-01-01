From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinact: 5.0.0 -> 5.0.2
Date: Fri, 01 Jan 2027 18:03:26 +0000
Message-ID: <610236.patch.8c265fd7502c@nixpkgs.nixlore.dev>
In-Reply-To: <610236@nixpkgs.nixlore.dev>
References: <610236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610236/commits/8c265fd7502c42c5e4cd3a858d2efb172fbfec6f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
(cherry picked from commit 8193546b3b2fb724577620f054036db3315caab0)
---
 pkgs/by-name/pi/pinact/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index 89d6d3527e0d..1d55c1a67396 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -15,17 +15,17 @@ in
 # go.mod for this package regularly requires a newer version than buildGoModule uses. See https://github.com/NixOS/nixpkgs/pull/472064 for details.
 buildGo127Module (finalAttrs: {
   pname = "pinact";
-  version = "5.0.0";
+  version = "5.0.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "suzuki-shunsuke";
     repo = "pinact";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VmLQmZDFBweh8O6VHcDQsAc6Ojcriw0oQymO6SkAVpU=";
+    hash = "sha256-jNG++cRlmJA14G97KATGbeKAo5a2H6CBVSvgkff66YQ=";
   };
 
-  vendorHash = "sha256-mAlwYacDZruLw9hMr77z6MYNPME+iPntJROK6Yd84uI=";
+  vendorHash = "sha256-vL2bv9m8PDCe42T0rLuwDkpaKSPGTDWrnVVOC03/nRA=";
 
   env.CGO_ENABLED = 0;
 
