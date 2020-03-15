From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! xmage: init at 1.4.42V6
Date: Sun, 15 Mar 2020 13:12:07 +0000
Message-ID: <82655.patch.ad80c2f74d73@nixpkgs.nixlore.dev>
In-Reply-To: <82655@nixpkgs.nixlore.dev>
References: <82655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82655/commits/ad80c2f74d730a56bedf4616be4fc0f0476607fc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xmage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/xmage/default.nix b/pkgs/games/xmage/default.nix
index 242b7edc3c51..17c6385cde5d 100644
--- a/pkgs/games/xmage/default.nix
+++ b/pkgs/games/xmage/default.nix
@@ -32,6 +32,7 @@ EOS
     description = "Magic Another Game Engine";
     license = licenses.mit;
     maintainers = with maintainers; [ matthiasbeyer ];
+    homepage = "http://xmage.de/";
   };
 
 }
