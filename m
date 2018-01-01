From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/85] python: uritools: 2.0.0 -> 2.0.1
Date: Mon, 01 Jan 2018 09:50:27 +0000
Message-ID: <33269.patch.f191212ccf3b@nixpkgs.nixlore.dev>
In-Reply-To: <33269@nixpkgs.nixlore.dev>
References: <33269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33269/commits/f191212ccf3b7e346c2782fd44f26724bd7fe1a9
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uritools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uritools/default.nix b/pkgs/development/python-modules/uritools/default.nix
index d680c29e224e..736a5130917b 100644
--- a/pkgs/development/python-modules/uritools/default.nix
+++ b/pkgs/development/python-modules/uritools/default.nix
@@ -3,11 +3,11 @@
 buildPythonPackage rec {
   pname = "uritools";
   name = "uritools-${version}";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "20d7881a947cd3c3bb452e2b541f44acc52febe9c4e3f6d05c55d559fb208c50";
+    sha256 = "97c74001adecce230299e2b916e95467ef7eed172fe67fd1f88b397cbc43a8e7";
   };
 
   propagatedBuildInputs = [ ipaddress ];
