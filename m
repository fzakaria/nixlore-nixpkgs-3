From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] tikzit: 2.0-rc3 -> 2.0
Date: Mon, 15 Oct 2018 18:50:04 +0000
Message-ID: <48479.patch.efc3f996f680@nixpkgs.nixlore.dev>
In-Reply-To: <48479@nixpkgs.nixlore.dev>
References: <48479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48479/commits/efc3f996f680d9f74f53f31c3ac4403ab0d1c468
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tikzit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tikzit/default.nix b/pkgs/tools/typesetting/tikzit/default.nix
index 94e62f3e8353..426f9dc886cf 100644
--- a/pkgs/tools/typesetting/tikzit/default.nix
+++ b/pkgs/tools/typesetting/tikzit/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "tikzit-${version}";
-  version = "2.0-rc3";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "tikzit";
     repo = "tikzit";
-    rev = "d005c0ab40b98a5d91a85e288715d948d25c2274";
-    sha256 = "1qbh1y9fgh947h27gifl3lz391sajdimaqadrf52m42b855b8qx3";
+    rev = "v${version}";
+    sha256 = "0fwxr9rc9vmw2jzpj084rygzyhp4xm3vm737668az600ln2scyad";
   };
 
   nativeBuildInputs = [ qmake qttools flex bison ];
