From: "Suvash Thapaliya" <suvash@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: pipenv: 10.1.2 -> 11.8.3
Date: Wed, 21 Mar 2018 10:14:11 +0000
Message-ID: <37547.patch.79fe28db3f5c@nixpkgs.nixlore.dev>
In-Reply-To: <37547@nixpkgs.nixlore.dev>
References: <37547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37547/commits/79fe28db3f5c3dc96c145bd331d22dc96dba1a65
X-GitHub-Login: suvash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates pipenv to the latest version available
---
 pkgs/development/tools/pipenv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index c5c406ef36c0..aa3200565bdf 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -2,11 +2,11 @@
 with python3Packages; buildPythonApplication rec {
     name = "${pname}-${version}";
     pname = "pipenv";
-    version = "10.1.2";
+    version = "11.8.3";
 
     src = fetchPypi {
       inherit pname version;
-      sha256 = "ce6dbb305fb1f262dba0dcb50c06591e4d146f7bfe079cc9f0ce3f89c7516ae9";
+      sha256 = "0bm8gcsfz70ynprr7i1z51sydfrbgm5wl1gnp0b88ql96axk0ww4";
     };
 
     LC_ALL = "en_US.UTF-8";
