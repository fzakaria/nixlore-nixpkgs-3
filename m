From: "name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zsh-command-time: change rev to date release
Date: Sun, 26 Nov 2017 20:40:33 +0000
Message-ID: <32083.patch.e8ea053acb48@nixpkgs.nixlore.dev>
In-Reply-To: <32083@nixpkgs.nixlore.dev>
References: <32083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32083/commits/e8ea053acb484e14cd1dcacdcee68a7b4f871918
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh-command-time/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh-command-time/default.nix b/pkgs/shells/zsh-command-time/default.nix
index 469dbcaa973a..ccf0aa685875 100644
--- a/pkgs/shells/zsh-command-time/default.nix
+++ b/pkgs/shells/zsh-command-time/default.nix
@@ -8,7 +8,7 @@
 #   '';
 
 stdenv.mkDerivation rec {
-  version = "rev-2111361";
+  version = "2017-05-09";
   name = "zsh-command-time-${version}";
 
   src = fetchFromGitHub {
