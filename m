From: "Ronny Pfannschmidt" <opensource@ronnypfannschmidt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fetchurl: add pypi.io base url under new name
Date: Sun, 29 Jan 2017 16:52:01 +0000
Message-ID: <22273.patch.fcda7d468272@nixpkgs.nixlore.dev>
In-Reply-To: <22273@nixpkgs.nixlore.dev>
References: <22273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22273/commits/fcda7d468272a1ef86b1a93284ad8410d70cc92f
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 5ae5eb105e79..99ab5d9051bb 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -386,6 +386,10 @@ rec {
   ];
 
   # Python PyPI mirrors
+  
+  pypiio = [
+    https://pypi.io/packages/
+  ];
   pypi = [
     https://pypi.io/packages/source/
   ];
