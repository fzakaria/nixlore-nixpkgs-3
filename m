From: "JC Brand" <jc@opkode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: 1.11.0 -> 1.11.1
Date: Sun, 13 Dec 2015 12:01:35 +0000
Message-ID: <11672.patch.7d71dda6dee4@nixpkgs.nixlore.dev>
In-Reply-To: <11672@nixpkgs.nixlore.dev>
References: <11672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11672/commits/7d71dda6dee4570064b3f5f8d226280b2755adf5
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index d20f4ae75494..17da59b353ed 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -686,10 +686,10 @@ let
   };
 
   fzf = buildFromGitHub {
-    rev = "0.11.0";
+    rev = "0.11.1";
     owner = "junegunn";
     repo = "fzf";
-    sha256 = "1jcvfdglmrsh7z6lasj2i7l3cwqd0ijhv5ywafmr7m1rn90nj1pf";
+    sha256 = "1zw1kq4d5sb1qia44q04i33yii9qwlwlwz8vxhln03d4631mhsra";
 
     buildInputs = [
       crypto ginkgo gomega junegunn.go-runewidth go-shellwords pkgs.ncurses text
