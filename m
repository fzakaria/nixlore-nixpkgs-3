From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gpu-screen-recorder: 6.2.3 -> 6.2.4
Date: Tue, 22 Dec 2026 23:59:45 +0000
Message-ID: <606212.patch.1399bb9db454@nixpkgs.nixlore.dev>
In-Reply-To: <606212@nixpkgs.nixlore.dev>
References: <606212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606212/commits/1399bb9db454d3ba199545d7b2f81ebc267de3b9
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.dec05eba.com/gpu-screen-recorder/log/?h=6.2.4&qt=range&q=6.2.3..6.2.4
Diff: https://git.dec05eba.com/gpu-screen-recorder/diff/?id=6.2.4&id2=6.2.3
---
 pkgs/by-name/gp/gpu-screen-recorder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 8ff573a669c7..eb1bd9bc91a8 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -32,7 +32,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder";
-  version = "6.2.3";
+  version = "6.2.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder";
     tag = finalAttrs.version;
-    hash = "sha256-zp/WGP9PbngPg+qRMnfBMbbCoiRvM/SIM6NPUgC/5Kk=";
+    hash = "sha256-/ggiKbzUNR1Ca/4MC1jzfrsDRhKpHCb//sAaytWcMtA=";
   };
 
   postPatch = ''
