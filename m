From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hifile: 0.10.1.0 -> 0.10.2.0
Date: Mon, 21 Dec 2026 19:47:58 +0000
Message-ID: <605675.patch.975e8fdc6055@nixpkgs.nixlore.dev>
In-Reply-To: <605675@nixpkgs.nixlore.dev>
References: <605675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605675/commits/975e8fdc6055b51009964a020b7d3c6669201599
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d52933c7d1689625b661c9e5ddd9e80c9692e68)
---
 pkgs/by-name/hi/hifile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index baaacdfa807d..4db69ef1b3c9 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -2,8 +2,8 @@
   lib,
   appimageTools,
   fetchurl,
-  version ? "0.10.1.0",
-  hash ? "sha256-4eDMt9vWAVnH9TTL+qsPfh7mgaaf0D6opaxSZ9iRN0Y=",
+  version ? "0.10.2.0",
+  hash ? "sha256-52RCgqZwt8UdywSKrWeIy9Xr8615ckMiW/VmLaM+hEs=",
 }:
 
 appimageTools.wrapType2 (finalAttrs: {
