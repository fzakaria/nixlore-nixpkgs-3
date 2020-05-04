From: "Johan Thomsen" <jth@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubeval: remove broken state
Date: Mon, 04 May 2020 11:13:00 +0000
Message-ID: <86759.patch.8f84e120f02a@nixpkgs.nixlore.dev>
In-Reply-To: <86759@nixpkgs.nixlore.dev>
References: <86759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86759/commits/8f84e120f02ae95f75c8bafb393b90ae5bf9c3f7
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubeval/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kubeval/default.nix b/pkgs/applications/networking/cluster/kubeval/default.nix
index da5cd37c160f..54be5956040c 100644
--- a/pkgs/applications/networking/cluster/kubeval/default.nix
+++ b/pkgs/applications/networking/cluster/kubeval/default.nix
@@ -19,6 +19,5 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ nicknovitski ];
     platforms = platforms.all;
-    broken = true;
   };
 }
