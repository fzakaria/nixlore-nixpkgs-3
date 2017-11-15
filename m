From: "Thomas Friese" <tasmo@tasmo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/74] typo typo fix
Date: Wed, 15 Nov 2017 22:48:16 +0000
Message-ID: <31719.patch.b3f44d6a441e@nixpkgs.nixlore.dev>
In-Reply-To: <31719@nixpkgs.nixlore.dev>
References: <31719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31719/commits/b3f44d6a441e35dc953fd4a55b5e77d5106b27b5
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/feedreaders/newsboat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
index ded48d18567d..bb0bce842780 100644
--- a/pkgs/applications/networking/feedreaders/newsboat/default.nix
+++ b/pkgs/applications/networking/feedreaders/newsboat/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage    = https://newsboat.org/;
     description = "An open-source RSS/Atom feed reader for the text console";
-    maintainers = with maintainers; [ nicknovitsk tasmo ];
+    maintainers = with maintainers; [ nicknovitski tasmo ];
     license     = licenses.mit;
     platforms   = platforms.unix;
   };
