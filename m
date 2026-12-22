From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyemby: 1.11 -> 1.12
Date: Tue, 22 Dec 2026 05:41:32 +0000
Message-ID: <605863.patch.8106df4f0148@nixpkgs.nixlore.dev>
In-Reply-To: <605863@nixpkgs.nixlore.dev>
References: <605863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605863/commits/8106df4f014805f9773bcf22e512662619d61779
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222054132.8mYmmK0I-z7iKAl-KogGjeSdjrwLhdNrBTD-IL3_AZw@z>

---
 pkgs/development/python-modules/pyemby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyemby/default.nix b/pkgs/development/python-modules/pyemby/default.nix
index 419d63a56d9b..257d48442b69 100644
--- a/pkgs/development/python-modules/pyemby/default.nix
+++ b/pkgs/development/python-modules/pyemby/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyemby";
-  version = "1.11";
+  version = "1.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mezz64";
     repo = "pyemby";
     tag = version;
-    hash = "sha256-zKqeJwQ/MG5TzZ0WzYSRsSlFd5u0R0sAQmSEi5x+BNE=";
+    hash = "sha256-RsrcMn9cp2JjNjI6liiIZEfHfAChQGuQYhC6BMiwvCc=";
   };
 
   build-system = [ setuptools ];
