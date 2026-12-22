From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterircd: 0.36.0 -> 0.37.0
Date: Tue, 22 Dec 2026 22:37:31 +0000
Message-ID: <606180.patch.6a04e6598b9c@nixpkgs.nixlore.dev>
In-Reply-To: <606180@nixpkgs.nixlore.dev>
References: <606180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606180/commits/6a04e6598b9c96ecc0a79356ceced9b91679ac0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matterircd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matterircd/package.nix b/pkgs/by-name/ma/matterircd/package.nix
index 4245ee3c7496..67fb9eb9d943 100644
--- a/pkgs/by-name/ma/matterircd/package.nix
+++ b/pkgs/by-name/ma/matterircd/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "matterircd";
-  version = "0.36.0";
+  version = "0.37.0";
 
   src = fetchFromGitHub {
     owner = "42wim";
     repo = "matterircd";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-5GSCUhJ6cnqNHB1kZuu20byfvPLfkFbZ6vgC3p8Xdy0=";
+    sha256 = "sha256-gLEZUCURWDjd+Gv275fqpbHVKrqX7cXcPPrxawaWen4=";
   };
 
   vendorHash = null;
