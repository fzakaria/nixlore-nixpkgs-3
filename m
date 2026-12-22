From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shipwright: 9.3.2 -> 9.3.3
Date: Tue, 22 Dec 2026 01:37:46 +0000
Message-ID: <605804.patch.725abe190922@nixpkgs.nixlore.dev>
In-Reply-To: <605804@nixpkgs.nixlore.dev>
References: <605804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605804/commits/725abe190922aea5eb442d019c48fafe988cd207
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/HarbourMasters/Shipwright/releases/tag/9.3.3
---
 pkgs/by-name/sh/shipwright/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index 2326e5209a24..67e568cd35b1 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -125,12 +125,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shipwright";
-  version = "9.3.2";
+  version = "9.3.3";
   src = fetchFromGitHub {
     owner = "harbourmasters";
     repo = "shipwright";
     tag = finalAttrs.version;
-    hash = "sha256-d41k9njFy1NoSdSNRYYbhFWxv7m7MkL4bY0YsVkZh9M=";
+    hash = "sha256-cdneOf/Uzhrv5Cy7BmhbsKBZPPVZykGtDuhjJ8YsSSw=";
     fetchSubmodules = true;
     branchName = "develop-dewey";
     postCheckout = ''
