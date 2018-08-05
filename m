From: "Francesco Gazzetta" <francygazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pybitmessage: use `pname` instead of `name`
Date: Sun, 05 Aug 2018 16:36:11 +0000
Message-ID: <44510.patch.26e939e22cba@nixpkgs.nixlore.dev>
In-Reply-To: <44510@nixpkgs.nixlore.dev>
References: <44510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44510/commits/26e939e22cba4885c2edbb66d33d24d30177175b
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/pybitmessage/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix b/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix
index 586b3006c266..3f6b23d70a05 100644
--- a/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pybitmessage/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, python2Packages, openssl }:
 
 python2Packages.buildPythonApplication rec {
-  name = "pybitmessage-${version}";
+  pname = "pybitmessage";
 
   version = "0.6.3.2";
 
