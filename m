From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grml-zsh-config: fix typo
Date: Sat, 05 Aug 2017 13:30:17 +0000
Message-ID: <27961.patch.a1d0012c2469@nixpkgs.nixlore.dev>
In-Reply-To: <27961@nixpkgs.nixlore.dev>
References: <27961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27961/commits/a1d0012c2469410188b2648bd7f20bb3026ce2ea
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/grml-zsh-config/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/grml-zsh-config/default.nix b/pkgs/shells/grml-zsh-config/default.nix
index b7e3e24d1849..a5482ce93cc7 100644
--- a/pkgs/shells/grml-zsh-config/default.nix
+++ b/pkgs/shells/grml-zsh-config/default.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     homepage = http://grml.org/zsh/;
     license = licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = with maintainters; [ msteen rvolosatovs ];
+    maintainers = with maintainers; [ msteen rvolosatovs ];
   };
 }
