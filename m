From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-cli: 2.0.1 -> 2.0.2
Date: Fri, 18 Dec 2026 19:18:05 +0000
Message-ID: <604359.patch.9b57f4db53f2@nixpkgs.nixlore.dev>
In-Reply-To: <604359@nixpkgs.nixlore.dev>
References: <604359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604359/commits/9b57f4db53f27b2379edaab352d4bd9b7d258dda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
index 4d81995d50e3..8184a61b7e08 100644
--- a/pkgs/by-name/st/stalwart-cli/package.nix
+++ b/pkgs/by-name/st/stalwart-cli/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart-cli";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3fUyS4uTi7xrfW26DO+v9UsEDA7+dWdOmRC2QeS6kIM=";
+    hash = "sha256-J3hP8zMqQmSkw4CxIdCn4Ltfc7A9WpwN8bQgPBEmX6M=";
   };
 
-  cargoHash = "sha256-5EpmoKzQxxgTp6D9WZ0ObAIEozYZCX4LQZSgHOwspAU=";
+  cargoHash = "sha256-pVycIz1Lr7lhthAlMBcV8YHLPUmXIhx+XAPLUvtxTiY=";
 
   __structuredAttrs = true;
 
