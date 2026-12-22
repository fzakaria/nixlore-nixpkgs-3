From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opnborg: 0.1.250 -> 0.1.256
Date: Tue, 22 Dec 2026 23:20:18 +0000
Message-ID: <606201.patch.9048e01f061f@nixpkgs.nixlore.dev>
In-Reply-To: <606201@nixpkgs.nixlore.dev>
References: <606201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606201/commits/9048e01f061f9b2d09ba8254650e500f7d24b33a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opnborg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opnborg/package.nix b/pkgs/by-name/op/opnborg/package.nix
index 7e25a4af5d13..6dbe0760b342 100644
--- a/pkgs/by-name/op/opnborg/package.nix
+++ b/pkgs/by-name/op/opnborg/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "opnborg";
-  version = "0.1.250";
+  version = "0.1.256";
 
   src = fetchFromGitHub {
     owner = "paepckehh";
     repo = "opnborg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RGiB7TCyydR67OTBml1u9Zhji+Arfq6DyBKtkStXPpM=";
+    hash = "sha256-ucJsO9P44xuBFu8LUI+nZy30wUqWt5uthUqXpjPlM/E=";
   };
 
-  vendorHash = "sha256-/L2gILqnf6U2Jnn9fq8fhmlvUCYj412zh8yIuADMB6I=";
+  vendorHash = "sha256-Mkjel+vEljKk3axE4zgHBCs7Ny729auuNaWLohibxpI=";
 
   ldflags = [
     "-s"
