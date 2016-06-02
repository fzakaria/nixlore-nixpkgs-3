From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/29] goPackages.b: init at 47184dd8c1d2c7e7f87dae8448ee2007cdf0c6c4
Date: Thu, 02 Jun 2016 00:11:53 +0000
Message-ID: <15914.patch.ab006158ae44@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/ab006158ae4490195418eb19bf38acd88022d121
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 2eef93965ff5..87e27d47420e 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2286,6 +2286,13 @@ let
     sha256 = "1135gmvcwnmk36zryxq554fmikrmg5c6y5ml00arqpagn5xhnmnl";
   };
 
+  b = buildFromGitHub rec {
+    rev    = "47184dd8c1d2c7e7f87dae8448ee2007cdf0c6c4";
+    owner  = "cznic";
+    repo   = "b";
+    sha256 = "1sdn73xv1l9hdiy57dhjlyrqs8xibb95lnm5jjycn5f9izjv5mba";
+  };
+
   ipfs = buildFromGitHub{
     rev = "7070b4d878baad57dcc8da80080dd293aa46cabd";
     version = "2016-01-12";
