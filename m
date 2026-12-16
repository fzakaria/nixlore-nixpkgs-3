From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cqlsh-rs: 0.5.18 -> 0.5.20
Date: Wed, 16 Dec 2026 21:23:36 +0000
Message-ID: <603412.patch.a741956cbf0a@nixpkgs.nixlore.dev>
In-Reply-To: <603412@nixpkgs.nixlore.dev>
References: <603412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603412/commits/a741956cbf0aca43bf137dd5a6dff0915204a7a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cq/cqlsh-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cq/cqlsh-rs/package.nix b/pkgs/by-name/cq/cqlsh-rs/package.nix
index 51e710e1b853..ef0a9ee91dd6 100644
--- a/pkgs/by-name/cq/cqlsh-rs/package.nix
+++ b/pkgs/by-name/cq/cqlsh-rs/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cqlsh-rs";
-  version = "0.5.18";
+  version = "0.5.20";
 
   src = fetchFromGitHub {
     owner = "scylladb";
     repo = "cqlsh-rs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZLBMXFpjg+9PYnSKXoXmGEmKt3I23NdBddkGP7qZTOE=";
+    hash = "sha256-/Gx41FWpshB2DVq4nzW8Hx2nEaACQyClJLfr2FQAF+A=";
   };
 
-  cargoHash = "sha256-A53V1jUpdhvX/+O9u1tseq3EnldClXLmScGuGgA+wK0=";
+  cargoHash = "sha256-aWmhf4HXZwyGi5yL70XJmU1i6KSfRfWO3AVS0V++ZdM=";
 
   __structuredAttrs = true;
 
