From: "wedens" <wedens@eldis.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: 0.10.4 -> 0.10.8
Date: Wed, 21 Oct 2015 10:49:36 +0000
Message-ID: <10508.patch.c67e8c16e3b8@nixpkgs.nixlore.dev>
In-Reply-To: <10508@nixpkgs.nixlore.dev>
References: <10508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10508/commits/c67e8c16e3b84dbb289b7258a96535fd82e3eba2
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 28b8360262a0..d9a35988979b 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -607,10 +607,10 @@ let
   };
 
   fzf = buildFromGitHub {
-    rev = "0.10.4";
+    rev = "0.10.8";
     owner = "junegunn";
     repo = "fzf";
-    sha256 = "06wda8pm1invnj4sfwcicw9qim3jdf9s1fcrai7xqz7wgy74qv1f";
+    sha256 = "0dkf2qb9k7x97lph6y45hmqqig4jkcg176c6jkf2r5866dydq549";
 
     buildInputs = [
       crypto ginkgo gomega junegunn.go-runewidth go-shellwords pkgs.ncurses text
