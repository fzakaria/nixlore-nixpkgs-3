From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.microsoft: 0.15.2 -> 0.16.0
Date: Wed, 16 Dec 2026 03:59:20 +0000
Message-ID: <603046.patch.394e684c41b2@nixpkgs.nixlore.dev>
In-Reply-To: <603046@nixpkgs.nixlore.dev>
References: <603046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603046/commits/394e684c41b2e212c427f0f5309918a42cbd7fb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index b79de9be72cf..719830190742 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -94,12 +94,12 @@ in
 
   microsoft = buildStyle rec {
     name = "Microsoft";
-    version = "0.15.2";
+    version = "0.16.0";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "Microsoft";
       rev = "v${version}";
-      hash = "sha256-BrdGsj+8oh/3tuJeH2ZSyG+Xe05rorq/YxwgQCRttDE=";
+      hash = "sha256-B26MqghB8lsHjNH2H6PCUBww9jYv1z2d+oBsqGxV3Xs=";
     };
     meta = {
       description = "Vale-compatible implementation of the Microsoft Writing Style Guide";
