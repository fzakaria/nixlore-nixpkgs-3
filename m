From: "Marios Fakiolas" <m.fakiolas@hotmail.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] pq-doctor: 0.58.0 -> 0.59.0
Date: Fri, 18 Dec 2026 16:20:44 +0000
Message-ID: <604279.patch.f1a4bb818ff6@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279/commits/f1a4bb818ff6ade19a3645abc28b35c0e63dbee5
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162044.qvCT6Ou5iyKk4A4vUP0-Q-GnUIG4REgMybxQJfFMO0Q@z>

---
 pkgs/by-name/pq/pq-doctor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pq/pq-doctor/package.nix b/pkgs/by-name/pq/pq-doctor/package.nix
index ec1a843ee193..9d26d3e390a7 100644
--- a/pkgs/by-name/pq/pq-doctor/package.nix
+++ b/pkgs/by-name/pq/pq-doctor/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pq-doctor";
-  version = "0.58.0";
+  version = "0.59.0";
 
   src = fetchFromGitHub {
     owner = "fakiolinho";
     repo = "pq-doctor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8PBvJxxIaxlGDodS3EqK4nLNBWhooiDv8PwWhi4DNL8=";
+    hash = "sha256-tMUCQacj5X7BLGNJSgBrHtefirCGrrCVG57KUfKydCk=";
   };
 
-  cargoHash = "sha256-mtIOcYua/d2BrrfsShoo7IwbfXqfGtmWkmFI9BandLI=";
+  cargoHash = "sha256-llB1ZOleq3eHKDzgkSpB5F4lTdLofr9KsBZzZHZSe4g=";
 
   __structuredAttrs = true;
 
