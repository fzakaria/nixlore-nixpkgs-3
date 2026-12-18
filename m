From: "Marios Fakiolas" <m.fakiolas@hotmail.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] pq-doctor: init at 0.61.0
Date: Fri, 18 Dec 2026 16:20:45 +0000
Message-ID: <604279.patch.af24fc49b588@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279/commits/af24fc49b588fc09cc70100f18d75caa38c2eaf9
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pq/pq-doctor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pq/pq-doctor/package.nix b/pkgs/by-name/pq/pq-doctor/package.nix
index 9d26d3e390a7..3655bc44d448 100644
--- a/pkgs/by-name/pq/pq-doctor/package.nix
+++ b/pkgs/by-name/pq/pq-doctor/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pq-doctor";
-  version = "0.59.0";
+  version = "0.61.0";
 
   src = fetchFromGitHub {
     owner = "fakiolinho";
     repo = "pq-doctor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tMUCQacj5X7BLGNJSgBrHtefirCGrrCVG57KUfKydCk=";
+    hash = "sha256-3PLE/h9sWcsRcp+jNVfNzbm4BP1ybr96Py7HrOYBzgw=";
   };
 
-  cargoHash = "sha256-llB1ZOleq3eHKDzgkSpB5F4lTdLofr9KsBZzZHZSe4g=";
+  cargoHash = "sha256-Aeh2hpxMHPSXksP1deR54QpPeNge5a2mW5UKbuXg8x0=";
 
   __structuredAttrs = true;
 
