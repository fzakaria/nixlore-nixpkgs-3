From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] goPackages.iter: init at 454541ec3da2a73fc34fd049b19ee5777bf19345
Date: Thu, 02 Jun 2016 00:11:51 +0000
Message-ID: <15914.patch.0d6c3aa0e320@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/0d6c3aa0e320434a80b227622529d0b57c24bd30
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 77658df9f076..067a8a855bfb 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2272,6 +2272,13 @@ let
     sha256 = "11yp7yg62bhw6jqdrlf2144bffk12jmb1nvqkm172pdhxfwrp3bf";
   };
 
+  iter = buildFromGitHub rec {
+    rev    = "454541ec3da2a73fc34fd049b19ee5777bf19345";
+    owner  = "bradfitz";
+    repo   = "iter";
+    sha256 = "0v07zlq2h2rjz5mdvh0rgizyzcj68qa235gci6hvlrai7igyi57i";
+  };
+
   ipfs = buildFromGitHub{
     rev = "7070b4d878baad57dcc8da80080dd293aa46cabd";
     version = "2016-01-12";
