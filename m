From: "Alojzy Leszcz" <alojzy.leszcz.semester130@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] I had messed up the PR set up and accidentally cancelled PR checks. Pushing another commit to restart them. Sorry.
Date: Thu, 31 Dec 2026 19:50:24 +0000
Message-ID: <609932.patch.aef28d8b6545@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/aef28d8b654542fe4c301b13fc07647f3885873e
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b4b2e69ea312..92008d7b76b1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3313,7 +3313,7 @@ with haskellLib;
       url = "https://hackage.haskell.org/package/pcre-light-0.5.0.0/pcre-light-0.5.0.0.tar.gz";
       hash = "sha256-BRCNauoiaMQnm4faZfhvQLhD+oIpZNQRiqvixZevxoE=";
     };
-    # 0.5.0.0 has no Hackage revision; the generated entry's
+    # 0.5.0.0 has no Hackage revision;the generated entry's
     # revision/editedCabalFile belong to 0.4.1.3.
     revision = null;
     editedCabalFile = null;
