From: "Brian Jones" <brian@uncannyworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/applications/networking/cluster/habitat/default.nix
Date: Fri, 14 Jun 2019 00:31:15 +0000
Message-ID: <63105.patch.baf519820d6e@nixpkgs.nixlore.dev>
In-Reply-To: <63105@nixpkgs.nixlore.dev>
References: <63105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63105/commits/baf519820d6e0bab9f38e1dad69522f467a87c0b
X-GitHub-Login: boj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Pierre <pierreis@users.noreply.github.com>
---
 pkgs/applications/networking/cluster/habitat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
index c68c39cd465d..d63b8be1e274 100644
--- a/pkgs/applications/networking/cluster/habitat/default.nix
+++ b/pkgs/applications/networking/cluster/habitat/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, rustPlatform, pkgconfig
+ { stdenv, lib, fetchFromGitHub, rustPlatform, pkgconfig, darwin
 , libsodium, libarchive, openssl, zeromq }:
 
 with rustPlatform;
