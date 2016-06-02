From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/29] goPackages.goskiplist: init at 2dfbae5fcf46374f166f8969cb07e167f1be6273
Date: Thu, 02 Jun 2016 00:11:52 +0000
Message-ID: <15914.patch.08fca8f31f4d@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/08fca8f31f4dc98c2c8a4410b9eeab71a3edf623
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 067a8a855bfb..2eef93965ff5 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2279,6 +2279,13 @@ let
     sha256 = "0v07zlq2h2rjz5mdvh0rgizyzcj68qa235gci6hvlrai7igyi57i";
   };
 
+  goskiplist = buildFromGitHub rec {
+    rev    = "2dfbae5fcf46374f166f8969cb07e167f1be6273";
+    owner  = "ryszard";
+    repo   = "goskiplist";
+    sha256 = "1135gmvcwnmk36zryxq554fmikrmg5c6y5ml00arqpagn5xhnmnl";
+  };
+
   ipfs = buildFromGitHub{
     rev = "7070b4d878baad57dcc8da80080dd293aa46cabd";
     version = "2016-01-12";
