From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cjdns: typo, please squash
Date: Sat, 29 Mar 2014 19:13:16 +0000
Message-ID: <2066.patch.eeddbbd3aa4c@nixpkgs.nixlore.dev>
In-Reply-To: <2066@nixpkgs.nixlore.dev>
References: <2066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2066/commits/eeddbbd3aa4c6ae0377b7e10b628ade8df63452b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cjdns.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index 9ed882a25599..9b715ec63849 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -8,8 +8,6 @@
 # (without too much shell hackery), a skeleton of the
 # configuration building lies commented out.
 
- shell hackery), 
-
 { config, pkgs, ... }:
 
 with pkgs.lib;
