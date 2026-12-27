From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cpyparsing: 2.4.7.2.4.9 -> 2.4.7.2.6.0
Date: Sun, 27 Dec 2026 18:46:01 +0000
Message-ID: <608167.patch.1ce2ea9c42df@nixpkgs.nixlore.dev>
In-Reply-To: <608167@nixpkgs.nixlore.dev>
References: <608167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608167/commits/1ce2ea9c42df446652eee411fa8390ccf695930b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227184601.XIbMX4UnYFJw52s-N0QChGserLa821zhmqrXWRU0xYk@z>

---
 pkgs/development/python-modules/cpyparsing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cpyparsing/default.nix b/pkgs/development/python-modules/cpyparsing/default.nix
index deff18ac5c26..d65766a1beea 100644
--- a/pkgs/development/python-modules/cpyparsing/default.nix
+++ b/pkgs/development/python-modules/cpyparsing/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "cpyparsing";
-  version = "2.4.7.2.4.9";
+  version = "2.4.7.2.6.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-U6Az3vPdVx31fwoJYIPGPqUK2tetUP/DDdYpMz/47hQ=";
+    hash = "sha256-l4/kNV+yKyAwvCwUf4vJELo0b0tzd+XxiwEP5UojX8o=";
   };
 
   nativeBuildInputs = [
