From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripple-rest: mark as broken
Date: Wed, 18 May 2016 18:24:44 +0000
Message-ID: <15545.patch.cea4790e59b4@nixpkgs.nixlore.dev>
In-Reply-To: <15545@nixpkgs.nixlore.dev>
References: <15545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15545/commits/cea4790e59b458af5e0f6844efce23da0b1190ec
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

development is frozen as of Nov 2015
author recommends migrating to RippleAPI
---
 pkgs/servers/rippled/ripple-rest.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/rippled/ripple-rest.nix b/pkgs/servers/rippled/ripple-rest.nix
index 01fd098c920f..3449645f1851 100644
--- a/pkgs/servers/rippled/ripple-rest.nix
+++ b/pkgs/servers/rippled/ripple-rest.nix
@@ -22,5 +22,6 @@ in nodePackages.buildNodePackage rec {
     homepage = https://github.com/ripple/ripple-rest;
     maintainers = with maintainers; [ offline ];
     license = [ licenses.mit ];
+    broken = true;
   };
 }
