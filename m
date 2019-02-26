From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lablgtk3: 3.0.beta4 -> 3.0.beta5
Date: Tue, 26 Feb 2019 11:09:31 +0000
Message-ID: <56407.patch.dff51f4246d8@nixpkgs.nixlore.dev>
In-Reply-To: <56407@nixpkgs.nixlore.dev>
References: <56407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56407/commits/dff51f4246d83725b7c4dab397a8e749829faa2d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lablgtk3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lablgtk3/default.nix b/pkgs/development/ocaml-modules/lablgtk3/default.nix
index 8da00b76393a..26131d0a98c8 100644
--- a/pkgs/development/ocaml-modules/lablgtk3/default.nix
+++ b/pkgs/development/ocaml-modules/lablgtk3/default.nix
@@ -10,7 +10,7 @@ let __dune = dune; in
 let dune = __dune.override { ocamlPackages = { inherit ocaml findlib; }; }; in
 
 stdenv.mkDerivation rec {
-  version = "3.0.beta4";
+  version = "3.0.beta5";
   pname = "lablgtk3";
   name = "ocaml${ocaml.version}-${pname}-${version}";
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "garrigue";
     repo = "lablgtk";
     rev = version;
-    sha256 = "1lppb7k4xb1a35i7klm9mz98hw8l2f8s7rivgzysi1sviqy1ds5d";
+    sha256 = "05n3pjy4496gbgxwbypfm2462njv6dgmvkcv26az53ianpwa4vzz";
   };
 
   nativeBuildInputs = [ pkgconfig ];
