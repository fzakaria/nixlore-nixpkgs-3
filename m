From: "Ruben Maher" <r@rkm.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flow: 0.57.2 -> 0.57.3
Date: Tue, 17 Oct 2017 00:43:00 +0000
Message-ID: <30490.patch.8ec75ae403ae@nixpkgs.nixlore.dev>
In-Reply-To: <30490@nixpkgs.nixlore.dev>
References: <30490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30490/commits/8ec75ae403ae5b654dbe4192da9de97d0fe4a376
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/flow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/flow/default.nix b/pkgs/development/tools/analysis/flow/default.nix
index 2f9d4f48d3f1..372295084d5a 100644
--- a/pkgs/development/tools/analysis/flow/default.nix
+++ b/pkgs/development/tools/analysis/flow/default.nix
@@ -3,14 +3,14 @@
 with lib;
 
 stdenv.mkDerivation rec {
-  version = "0.57.2";
+  version = "0.57.3";
   name = "flow-${version}";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "flow";
     rev = "v${version}";
-    sha256 = "04fqnan9m69rjwvm97p0br1wd862ldiybp0v2nqlm6giaaa691r0";
+    sha256 = "0pmgj2mv4pmgw8slh4gdj7jskcgxbdsy09arh5rnwf0byy81fky6";
   };
 
   installPhase = ''
