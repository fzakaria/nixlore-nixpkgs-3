From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.cohttp=5Fstatic=5Fhandler:_0.17.0_?= =?utf-8?q?=E2=86=92_0.17.1?=
Date: Mon, 28 Dec 2026 12:31:15 +0000
Message-ID: <608453.patch.ac236e7afa48@nixpkgs.nixlore.dev>
In-Reply-To: <608453@nixpkgs.nixlore.dev>
References: <608453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608453/commits/ac236e7afa485950b0ec59ca97ea112439d796a0
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index b5a5e9b60231..b2e2e625f3d7 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -444,7 +444,8 @@ with self;
 
   cohttp_static_handler = janePackage {
     pname = "cohttp_static_handler";
-    hash = "sha256-RB/sUq1tL8A3m9YhHHx2LFqoExTX187VeZI9MRb1NeA=";
+    version = "0.17.1";
+    hash = "sha256-an+ey5ifceiWLy2u3W9VHqvvWdKwLPj1vE7XT8tXWns=";
     meta.description = "Library for easily creating a cohttp handler for static files";
     propagatedBuildInputs = [ cohttp-async_5_3 ];
     __darwinAllowLocalNetworking = true;
