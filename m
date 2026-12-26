From: "ymstnt" <ymstnt@ymstnt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hifile: 0.10.2.0 -> 0.10.4.0
Date: Sat, 26 Dec 2026 17:05:30 +0000
Message-ID: <607701.patch.969ddeae5589@nixpkgs.nixlore.dev>
In-Reply-To: <607701@nixpkgs.nixlore.dev>
References: <607701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607701/commits/969ddeae558969a9e7b318362e02c8739af1c037
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.hifile.app/changelog
---
 pkgs/by-name/hi/hifile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index 4db69ef1b3c9..875928fc1ef1 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -2,8 +2,8 @@
   lib,
   appimageTools,
   fetchurl,
-  version ? "0.10.2.0",
-  hash ? "sha256-52RCgqZwt8UdywSKrWeIy9Xr8615ckMiW/VmLaM+hEs=",
+  version ? "0.10.4.0",
+  hash ? "sha256-1CR8VmZCgXfcNvvsg2P/BkvkLlwq0DCEfWgFSgVwSNc=",
 }:
 
 appimageTools.wrapType2 (finalAttrs: {
