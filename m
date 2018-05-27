From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.bokeh: fix name format
Date: Sun, 27 May 2018 12:39:00 +0000
Message-ID: <41135.patch.95620f1cf5ea@nixpkgs.nixlore.dev>
In-Reply-To: <41135@nixpkgs.nixlore.dev>
References: <41135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41135/commits/95620f1cf5ea70d819cdb190e825507197b7ef21
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bokeh/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
index 1d2ccc2d5106..85653daaa40a 100644
--- a/pkgs/development/python-modules/bokeh/default.nix
+++ b/pkgs/development/python-modules/bokeh/default.nix
@@ -33,7 +33,6 @@
 
 buildPythonPackage rec {
   pname = "bokeh";
-  name = "${pname}${version}";
   version = "0.12.15";
 
   src = fetchPypi {
