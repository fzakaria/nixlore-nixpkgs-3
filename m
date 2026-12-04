From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aptakube: 1.23.0 -> 1.23.2
Date: Fri, 04 Dec 2026 05:39:48 +0000
Message-ID: <597352.patch.b99cbd213692@nixpkgs.nixlore.dev>
In-Reply-To: <597352@nixpkgs.nixlore.dev>
References: <597352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597352/commits/b99cbd21369212263741cb4505282bfe827fedb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aptakube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/aptakube/package.nix b/pkgs/by-name/ap/aptakube/package.nix
index 56f58749a04e..1abf5607de78 100644
--- a/pkgs/by-name/ap/aptakube/package.nix
+++ b/pkgs/by-name/ap/aptakube/package.nix
@@ -23,11 +23,11 @@ stdenvNoCC.mkDerivation (
     sources = {
       aarch64-darwin = {
         name = "Aptakube_${finalAttrs.version}_universal.dmg";
-        hash = "sha256-rlQehd722iXHiHD7lKz+4+BoXbo433/dcxNuVfLB+sw=";
+        hash = "sha256-dHF3UhRqrTlgkUG+YQ4o1s4Pbmfz0YnHPAwWLwrrEVU=";
       };
       x86_64-linux = {
         name = "aptakube_${finalAttrs.version}_amd64.deb";
-        hash = "sha256-p/XK89f97KUM6ubIpEoHXwv6mWmK6rUcGuxPNJ7YWRc=";
+        hash = "sha256-7QeCDwRx5natSuYQAL++bfZZlPNrG6O6jnXdCvqVj6c=";
       };
     };
 
@@ -42,7 +42,7 @@ stdenvNoCC.mkDerivation (
   in
   {
     pname = "aptakube";
-    version = "1.23.0";
+    version = "1.23.2";
 
     __structuredAttrs = true;
     strictDeps = true;
