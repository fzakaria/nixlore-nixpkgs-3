From: "Philipp Steinpass" <philipp@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] maintainers -> list
Date: Tue, 18 Oct 2016 14:57:13 +0000
Message-ID: <19651.patch.b73c036314de@nixpkgs.nixlore.dev>
In-Reply-To: <19651@nixpkgs.nixlore.dev>
References: <19651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19651/commits/b73c036314de8009e77038531cd4fe1e177b5390
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/dehydrated/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/dehydrated/default.nix b/pkgs/tools/admin/dehydrated/default.nix
index 8ccfe314756b..6bd915e70508 100644
--- a/pkgs/tools/admin/dehydrated/default.nix
+++ b/pkgs/tools/admin/dehydrated/default.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation rec {
     description = "Letsencrypt/acme client implemented as a shell-script";
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = maintainers.pstn;
+    maintainers = [ maintainers.pstn ];
   };
 }
