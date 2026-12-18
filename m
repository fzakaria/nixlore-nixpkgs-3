From: "Marios Fakiolas" <m.fakiolas@hotmail.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] pq-doctor: 0.57.0 -> 0.58.0
Date: Fri, 18 Dec 2026 16:20:43 +0000
Message-ID: <604279.patch.43ef04bad723@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279/commits/43ef04bad7233f6d4cc3a23b957d6edfeba3a9f5
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162043.m6kbkZ7IwfgWIKU-SMDGE-oRHez8SlTuDG5plKiUL5Q@z>

---
 pkgs/by-name/pq/pq-doctor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pq/pq-doctor/package.nix b/pkgs/by-name/pq/pq-doctor/package.nix
index 4579b0abac6a..ec1a843ee193 100644
--- a/pkgs/by-name/pq/pq-doctor/package.nix
+++ b/pkgs/by-name/pq/pq-doctor/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pq-doctor";
-  version = "0.57.0";
+  version = "0.58.0";
 
   src = fetchFromGitHub {
     owner = "fakiolinho";
     repo = "pq-doctor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RtC4FZZYJFj4YlCU5hguZtkr98awOYBOkDMe2Tki7dc=";
+    hash = "sha256-8PBvJxxIaxlGDodS3EqK4nLNBWhooiDv8PwWhi4DNL8=";
   };
 
-  cargoHash = "sha256-LttB/T3hDu/nvFo5XWI0Bc2ZZ02eky6Wbmzv2D25Suc=";
+  cargoHash = "sha256-mtIOcYua/d2BrrfsShoo7IwbfXqfGtmWkmFI9BandLI=";
 
   __structuredAttrs = true;
 
