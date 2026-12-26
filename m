From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nakama: 3.42.0 -> 3.43.1
Date: Sat, 26 Dec 2026 20:15:40 +0000
Message-ID: <607751.patch.145e3e94954e@nixpkgs.nixlore.dev>
In-Reply-To: <607751@nixpkgs.nixlore.dev>
References: <607751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607751/commits/145e3e94954e4b5ac978af83609913aff524d0e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nakama/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nakama/package.nix b/pkgs/by-name/na/nakama/package.nix
index 25119851695b..d64adac12596 100644
--- a/pkgs/by-name/na/nakama/package.nix
+++ b/pkgs/by-name/na/nakama/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nakama";
-  version = "3.42.0";
+  version = "3.43.1";
 
   src = fetchFromGitHub {
     owner = "heroiclabs";
     repo = "nakama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hV0o+qv2HEgARpr8Xhc46B0hQLroq3A3PZcoyDysZdY=";
+    hash = "sha256-zSOL3Ao15jG0zYTKwVQevFYhoJOWnm0BEZY1bhbn4pw=";
   };
 
   vendorHash = null;
