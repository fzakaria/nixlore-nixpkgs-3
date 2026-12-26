From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: 51.0.1 -> 52.0.1
Date: Sat, 26 Dec 2026 04:10:54 +0000
Message-ID: <607501.patch.7c6417d3c40e@nixpkgs.nixlore.dev>
In-Reply-To: <607501@nixpkgs.nixlore.dev>
References: <607501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607501/commits/7c6417d3c40e5838ab2b084faa0e7ec62759a6ea
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bytecodealliance/wasmtime/compare/v51.0.1...v52.0.1

Changelog: https://github.com/bytecodealliance/wasmtime/blob/v52.0.1/RELEASES.md
---
 pkgs/by-name/wa/wasmtime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 53d225ae6f25..ae5ea392e06a 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -29,9 +29,9 @@ let
       cargoHash = "sha256-DPQdlPLKQjgc508viGxRdFGrdxeERlzwQs42OVBkpjU=";
     };
     main = {
-      version = "51.0.1";
-      hash = "sha256-XpOG9EkLGQ/vwUV0E52gPxneAxvITQk1SZA1shLpm60=";
-      cargoHash = "sha256-fnC06JMO8kMBdUECAxQghMZoWt2wSquIK7/asxWYfYA=";
+      version = "52.0.1";
+      hash = "sha256-Y3qZ4e0EclQ4RSAVb4vCSmLzmRTLdIxovZt1c/P4kK4=";
+      cargoHash = "sha256-I3slbc7RhMEMhZeNnvJonhUYRo6FAaR3pwHpq3NztIo=";
     };
   };
   source = sources.${variant};
