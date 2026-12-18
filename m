From: "Marios Fakiolas" <m.fakiolas@hotmail.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] pq-doctor: 0.52.0
Date: Fri, 18 Dec 2026 16:20:39 +0000
Message-ID: <604279.patch.bfebdba1a8a8@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279/commits/bfebdba1a8a89cf9a2c43e63eb1a698efaac3273
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162039.Y4JKEvGdOSY1uyEMFmaeuh7-v-DzXt0GYNvV25xk1KY@z>

---
 pkgs/by-name/pq/pq-doctor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pq/pq-doctor/package.nix b/pkgs/by-name/pq/pq-doctor/package.nix
index e8931e32803a..5de610315911 100644
--- a/pkgs/by-name/pq/pq-doctor/package.nix
+++ b/pkgs/by-name/pq/pq-doctor/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pq-doctor";
-  version = "0.24.0";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     owner = "fakiolinho";
     repo = "pq-doctor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9X7I6c2l3eqnEp9gq+F1IsadROskgwj7XRA6pyYdI84=";
+    hash = "sha256-u58owXy7XKT08RwN9xXCKJ5XPisBcl0cw1C121/lxs8=";
   };
 
-  cargoHash = "sha256-sS0R7Hmt/TsYtRfARSzWoCd1i447sCDslgms46EtHns=";
+  cargoHash = "sha256-XH7Y4lr2Jz0Im4eXCtwQjzc3BUVsXBQnZ2G4mCGneEE=";
 
   __structuredAttrs = true;
 
