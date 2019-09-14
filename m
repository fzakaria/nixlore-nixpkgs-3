From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: Remove todo about mysql support
Date: Sat, 14 Sep 2019 09:28:52 +0000
Message-ID: <68775.patch.bab6e6eb043e@nixpkgs.nixlore.dev>
In-Reply-To: <68775@nixpkgs.nixlore.dev>
References: <68775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68775/commits/bab6e6eb043ea3f1e4be130b807a94d24d19b2e0
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitLab has ended MySQL support.
https://about.gitlab.com/2019/06/27/removing-mysql-support/
---
 nixos/modules/services/misc/gitlab.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index bcf0603c6f39..66da6864fca9 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -1,7 +1,5 @@
 { config, lib, pkgs, utils, ... }:
 
-# TODO: support non-postgresql
-
 with lib;
 
 let
