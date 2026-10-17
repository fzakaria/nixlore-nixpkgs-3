From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitebophir: 1.19.1 -> 2.18.64
Date: Sat, 17 Oct 2026 18:32:47 +0000
Message-ID: <575352.patch.c18196400231@nixpkgs.nixlore.dev>
In-Reply-To: <575352@nixpkgs.nixlore.dev>
References: <575352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575352/commits/c18196400231a2948dda3f71ae4459ae9620ed9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whitebophir/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whitebophir/package.nix b/pkgs/by-name/wh/whitebophir/package.nix
index a25476bba334..becfbc30bcff 100644
--- a/pkgs/by-name/wh/whitebophir/package.nix
+++ b/pkgs/by-name/wh/whitebophir/package.nix
@@ -8,18 +8,18 @@
 
 buildNpmPackage rec {
   pname = "whitebophir";
-  version = "1.19.1";
+  version = "2.18.64";
 
   src = fetchFromGitHub {
     owner = "lovasoa";
     repo = "whitebophir";
     rev = "v${version}";
-    hash = "sha256-4T7s9WrpyHVPcw0QY0C0sczDJYKzA4bAAfEv8q2pOy4=";
+    hash = "sha256-sCKSzld/T2E/LVuZDOKERZFJQD5Scupj++WooTlinVc=";
   };
 
   inherit nodejs;
 
-  npmDepsHash = "sha256-mKDkkX7vWrnfEg1D65bqn/MtyUS0DKjTtkDW6ebso7g=";
+  npmDepsHash = "sha256-iZ+wKusCb4Nv9yD8vHO7jf5NYPoCAQsdkbosl6VvZxk=";
 
   # geckodriver tries to access network
   npmFlags = [ "--ignore-scripts" ];
