From: "Mathis Antony" <sveitser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.black: remove unnecessary name attribute
Date: Tue, 03 Apr 2018 12:46:15 +0000
Message-ID: <38386.patch.26e5d30b0833@nixpkgs.nixlore.dev>
In-Reply-To: <38386@nixpkgs.nixlore.dev>
References: <38386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38386/commits/26e5d30b08333620e1ed6e2e7a7086a2066cffd3
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/black/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index 460bd641d3ff..e9e62b16c26b 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -3,7 +3,6 @@
 buildPythonPackage rec {
   pname = "black";
   version = "18.4a0";
-  name = "${pname}-${version}";
 
   disabled = pythonOlder "3.6";
 
