From: "Aaron Schif" <aaronschif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] Typo in name
Date: Fri, 11 Sep 2015 00:36:22 +0000
Message-ID: <9784.patch.ca2563c92b26@nixpkgs.nixlore.dev>
In-Reply-To: <9784@nixpkgs.nixlore.dev>
References: <9784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9784/commits/ca2563c92b26b96b90e37b6cf7e64459571ff0cf
X-GitHub-Login: danwwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python/pyenv/pyenv-virtualenvwrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python/pyenv/pyenv-virtualenvwrapper.nix b/pkgs/development/python/pyenv/pyenv-virtualenvwrapper.nix
index 553c1024bef9..3c5c80abd0b0 100644
--- a/pkgs/development/python/pyenv/pyenv-virtualenvwrapper.nix
+++ b/pkgs/development/python/pyenv/pyenv-virtualenvwrapper.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl }:
 stdenv.mkDerivation rec {
-    name = "pyenv-virtualenv-${version}";
+    name = "pyenv-virtualenvwrapper-${version}";
     version = "20140609";
 
     src = fetchurl {
