From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: 51.0.1 -> 52.0.0
Date: Mon, 21 Dec 2026 09:11:57 +0000
Message-ID: <605392.patch.3b005a1b5bd7@nixpkgs.nixlore.dev>
In-Reply-To: <605392@nixpkgs.nixlore.dev>
References: <605392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605392/commits/3b005a1b5bd7a8508b5ff7d1ca044b2bb3cc63e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 53d225ae6f25..926708f7ca9a 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -29,9 +29,9 @@ let
       cargoHash = "sha256-DPQdlPLKQjgc508viGxRdFGrdxeERlzwQs42OVBkpjU=";
     };
     main = {
-      version = "51.0.1";
-      hash = "sha256-XpOG9EkLGQ/vwUV0E52gPxneAxvITQk1SZA1shLpm60=";
-      cargoHash = "sha256-fnC06JMO8kMBdUECAxQghMZoWt2wSquIK7/asxWYfYA=";
+      version = "52.0.0";
+      hash = "sha256-x81exOkzXb6iEUcwv1tDp5ejzdmhvDZ93RlI7KvVb4c=";
+      cargoHash = "sha256-/QtWdbW0xK2Jry7H6UBG9BCFY0gpeLpnhXit2bTlSuQ=";
     };
   };
   source = sources.${variant};
