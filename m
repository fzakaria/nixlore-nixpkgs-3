From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] nwjs: 0.120.0 -> 0.123.0
Date: Fri, 01 Jan 2027 09:52:39 +0000
Message-ID: <610097.patch.8192d0ca51fa@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/8192d0ca51fafce6c1ae3413d2a07326696e8584
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 095299e3d4e53d0ca471eda156a2d5b442756f93)
---
 pkgs/by-name/nw/nwjs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
index c28d5675fd77..118fceea53d2 100644
--- a/pkgs/by-name/nw/nwjs/package.nix
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -114,7 +114,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nwjs";
-  version = "0.120.0";
+  version = "0.123.0";
 
   src =
     let
@@ -183,19 +183,19 @@ stdenv.mkDerivation (finalAttrs: {
       {
         normal-arm64 = fetchurl {
           url = mkUrl "normal" "arm64";
-          hash = "sha256-ItV8H4ARgevqMNJP/1c61X2K5JiryPfTRsxhcoTcjns=";
+          hash = "sha256-BQSwEY7HiCZbz6FKJBXCRvL+UwCaI26S9Ksm/m8dOsw=";
         };
         normal-x64 = fetchurl {
           url = mkUrl "normal" "x64";
-          hash = "sha256-p1AsJInaVzHQIPMuD4zcT5a5IBLeU6og2gWtgquP2/U=";
+          hash = "sha256-aeBwrTzlYRa++EFGM2tCRA0HWPgzcNMIZjTBjWKNLjs=";
         };
         sdk-arm64 = fetchurl {
           url = mkUrl "sdk" "arm64";
-          hash = "sha256-hUsz4wkJaO76/18HwZVRmqPuIvSGdptGgXBjQdjKXkA=";
+          hash = "sha256-Aup2iT64F2bPO5wUQighWrNnNUiq3QAf5p0Ds0LrrR4=";
         };
         sdk-x64 = fetchurl {
           url = mkUrl "sdk" "x64";
-          hash = "sha256-l7rvsXldwXo7jkXrwDYXZ93VKqM5oBXGJ6Q4HWlF/p8=";
+          hash = "sha256-cdrgA9UF1RHjgiLPsBhJmqfTtBwg1Dap9HYr5hBa724=";
         };
       };
 
