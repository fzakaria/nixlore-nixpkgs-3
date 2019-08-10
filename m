From: "pablo1107" <dealberapablo07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pure-prompt: add pablovsky as maintainer
Date: Sat, 10 Aug 2019 08:46:34 +0000
Message-ID: <66427.patch.928fb53442ab@nixpkgs.nixlore.dev>
In-Reply-To: <66427@nixpkgs.nixlore.dev>
References: <66427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66427/commits/928fb53442ab4f4c4996f94bea383d5c2478f53c
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/pure-prompt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/pure-prompt/default.nix b/pkgs/shells/zsh/pure-prompt/default.nix
index c82508ab58a3..5696ed61b975 100644
--- a/pkgs/shells/zsh/pure-prompt/default.nix
+++ b/pkgs/shells/zsh/pure-prompt/default.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/sindresorhus/pure;
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ pacien ];
+    maintainers = with maintainers; [ pacien pablovsky ];
   };
 }
