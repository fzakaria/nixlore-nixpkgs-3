From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: add onecolor
Date: Sat, 18 May 2019 03:55:39 +0000
Message-ID: <61654.patch.cc2dc2d7ca44@nixpkgs.nixlore.dev>
In-Reply-To: <61654@nixpkgs.nixlore.dev>
References: <61654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61654/commits/cc2dc2d7ca447f85e523d3c411ba34783bd2c1a4
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JavaScript color calculation toolkit for node.js and the browser.
---
 pkgs/development/node-packages/node-packages-v10.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
index 383ab5b860a4..d13a5c5e6d9a 100644
--- a/pkgs/development/node-packages/node-packages-v10.json
+++ b/pkgs/development/node-packages/node-packages-v10.json
@@ -88,6 +88,7 @@
 , { "npm2nix": "git://github.com/NixOS/npm2nix.git#5.12.0" }
 , "npm-check-updates"
 , "ocaml-language-server"
+, "onecolor"
 , "peerflix"
 , "peerflix-server"
 , "pnpm"
