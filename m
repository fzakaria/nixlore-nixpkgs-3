From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] t3code: 0.1.17 -> 0.1.18
Date: Sat, 26 Dec 2026 02:55:43 +0000
Message-ID: <607480.patch.c9e795194577@nixpkgs.nixlore.dev>
In-Reply-To: <607480@nixpkgs.nixlore.dev>
References: <607480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607480/commits/c9e795194577fcea3222e5fcc8c7d6a65661a4f2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 9d364c58d63c..2186abb609a4 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (
   in
   {
     pname = "t3code-unwrapped";
-    version = "0.1.17";
+    version = "0.1.18";
     strictDeps = true;
     __structuredAttrs = true;
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation (
       owner = "pingdotgg";
       repo = "t3code";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-S9Rq49GulW3bryT66IfT1wvAtw5zswnT8JvfPwgxazM=";
+      hash = "sha256-XZCFcfX3hXEYxmWjqo+18tLf/pGuvkUye1K8WXK9L04=";
     };
 
     patches = lib.optional stdenv.hostPlatform.isLinux ./use-system-browser.patch;
@@ -122,7 +122,7 @@ stdenv.mkDerivation (
         ;
 
       fetcherVersion = 5;
-      hash = "sha256-/OnlJ15FHNm53qjSpTW5l8007olKp5cAuJ18dk6VAzI=";
+      hash = "sha256-17nEz52MVS4lZkP5sPaOuLJAxJvj8AUhn0M5lm3eUZA=";
     };
 
     # Don't let pnpm reinstall dependencies after the version update.
