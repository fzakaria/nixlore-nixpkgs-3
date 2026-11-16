From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bendsql: 0.34.2 -> 0.35.0
Date: Mon, 16 Nov 2026 10:16:09 +0000
Message-ID: <588953.patch.26c486d0fe25@nixpkgs.nixlore.dev>
In-Reply-To: <588953@nixpkgs.nixlore.dev>
References: <588953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588953/commits/26c486d0fe25bc0f6b4ae0c492386970223b9e0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bendsql/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bendsql/package.nix b/pkgs/by-name/be/bendsql/package.nix
index 6405b260da12..a53b7fba40b5 100644
--- a/pkgs/by-name/be/bendsql/package.nix
+++ b/pkgs/by-name/be/bendsql/package.nix
@@ -14,14 +14,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "bendsql";
-  version = "0.34.2";
+  version = "0.35.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-TSHUts54DfgWMTHuCUzjRdDVx6QXpOm+5Lhli6rlnqQ=";
+    hash = "sha256-75HMJUTlhPsrEsnm5Fr2dVaL3jbFcXn4q5OUdMz2zs4=";
   };
 
-  cargoHash = "sha256-ST2ybXxXMd5MRFaITEoFRw0/yx+dOkff6vVm3mW87A4=";
+  cargoHash = "sha256-Yb+6oFqzScUzpyXeVkLnxMBaokwV1ecCUQQo1HZ8kLI=";
 
   nativeBuildInputs = [ pkg-config ];
 
