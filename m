From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-zsh-plugin: 1.0.0-unstable-2026-11-02 -> 1.0.0-unstable-2026-12-16
Date: Thu, 17 Dec 2026 02:01:41 +0000
Message-ID: <603479.patch.1020148d518b@nixpkgs.nixlore.dev>
In-Reply-To: <603479@nixpkgs.nixlore.dev>
References: <603479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603479/commits/1020148d518b1632512e10ad98aefc631d758c43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf-zsh-plugin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fz/fzf-zsh-plugin/package.nix b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
index c0321880bcef..1daac154e0fd 100644
--- a/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
+++ b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "fzf-zsh-plugin";
-  version = "1.0.0-unstable-2026-11-02";
+  version = "1.0.0-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "unixorn";
     repo = "fzf-zsh-plugin";
-    rev = "824f508faa36ca5fdbeefaf471393acb0b2c5415";
-    hash = "sha256-xcg8vszfpaSaxGc2UL0ReFXqX9oTz1iRfSVIAyHL7fE=";
+    rev = "fc63436fab4ce1c5ae254e8c42a489089ffcd7d7";
+    hash = "sha256-1eZTiJluFfIntrqSj4x//0TXGANySTw8K3TA1xQ33/w=";
   };
 
   strictDeps = true;
