From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/57] mautrix-discord: 0.7.7 -> 0.7.8
Date: Sat, 26 Dec 2026 21:42:24 +0000
Message-ID: <607782.patch.e44db8250dec@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/e44db8250decc8b21a183a747a6d5b99f4559c09
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mautrix/discord/compare/v0.7.7...v0.7.8

Changelog: https://github.com/mautrix/discord/blob/v0.7.8/CHANGELOG.md
(cherry picked from commit 93d7f31cf4cb1aeb783c62eae778336415e43690)
---
 pkgs/by-name/ma/mautrix-discord/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-discord/package.nix b/pkgs/by-name/ma/mautrix-discord/package.nix
index eb73d935f419..faf64b0d873f 100644
--- a/pkgs/by-name/ma/mautrix-discord/package.nix
+++ b/pkgs/by-name/ma/mautrix-discord/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule rec {
   pname = "mautrix-discord";
-  version = "0.7.7";
+  version = "0.7.8";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "discord";
     rev = "v${version}";
-    hash = "sha256-Cz62UyWlIXGDmf0oki9opTbSl8H96g9kDzspNLzPcmc=";
+    hash = "sha256-Lh0nqTLLidQanael88vyI7qUTSzkiYvBOgecl7dwuwY=";
   };
 
-  vendorHash = "sha256-mCOnIKFt0sEB/vR94j8oo2feIsRcpQ4w9rEchR6lLG8=";
+  vendorHash = "sha256-X8+1BEKwIKd24MFOlWSdh4ce6MF0CY1AA7LMkWdYzu0=";
 
   ldflags = [
     "-s"
