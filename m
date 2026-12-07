From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go2tv: 2.9.0 -> 3.0.0
Date: Mon, 07 Dec 2026 01:55:16 +0000
Message-ID: <598550.patch.60d1c22cfb49@nixpkgs.nixlore.dev>
In-Reply-To: <598550@nixpkgs.nixlore.dev>
References: <598550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598550/commits/60d1c22cfb4929b6bbd196ccc33b8ae520cbdd3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go2tv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go2tv/package.nix b/pkgs/by-name/go/go2tv/package.nix
index ed7023aef8bd..10499c6cbd01 100644
--- a/pkgs/by-name/go/go2tv/package.nix
+++ b/pkgs/by-name/go/go2tv/package.nix
@@ -19,16 +19,16 @@
 
 buildGoModule rec {
   pname = "go2tv" + lib.optionalString (!withGui) "-lite";
-  version = "2.9.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "alexballas";
     repo = "go2tv";
     tag = "v${version}";
-    hash = "sha256-m/nBcD6zT32/FTmHeeV6POx0iU6+3oPVZOiyVwDgyHs=";
+    hash = "sha256-eddTa8Y5vRkN6cuFOWtu3YWNIsgQ8gDINgdSN1q5C7A=";
   };
 
-  vendorHash = "sha256-Mm2RmqeGofF+bNZ6K3BmCOU3AG2tB4Qo5y5PQh2VloU=";
+  vendorHash = "sha256-G2mG0Cx2a71/2LR7gwU/q0GAVVMOtJ9IBIUqMmejsZ8=";
 
   nativeBuildInputs = [ pkg-config ];
 
