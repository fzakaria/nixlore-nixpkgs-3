From: "Jason Felice" <jason.m.felice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lastpass-cli: add meta.mainProgram
Date: Wed, 30 Dec 2026 19:14:31 +0000
Message-ID: <609537.patch.95f73942305c@nixpkgs.nixlore.dev>
In-Reply-To: <609537@nixpkgs.nixlore.dev>
References: <609537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609537/commits/95f73942305c4bdd56be9081a8c96b3cdbb5a13b
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/la/lastpass-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lastpass-cli/package.nix b/pkgs/by-name/la/lastpass-cli/package.nix
index 851702c29d62..f63ac08de183 100644
--- a/pkgs/by-name/la/lastpass-cli/package.nix
+++ b/pkgs/by-name/la/lastpass-cli/package.nix
@@ -65,5 +65,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ vinylen ];
+    mainProgram = "lpass";
   };
 }
