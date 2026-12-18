From: "Marios Fakiolas" <m.fakiolas@hotmail.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] pq-doctor: 0.24.0
Date: Fri, 18 Dec 2026 16:20:38 +0000
Message-ID: <604279.patch.4575d6815b7d@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279/commits/4575d6815b7d21ed2c6c7e6054e384410bd029ac
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162038.zsgVHOXpuTlryHOdPyUbteyEcDh3HoArbRl3RXa5iW4@z>

---
 pkgs/by-name/pq/pq-doctor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pq/pq-doctor/package.nix b/pkgs/by-name/pq/pq-doctor/package.nix
index f6d8be2eb410..e8931e32803a 100644
--- a/pkgs/by-name/pq/pq-doctor/package.nix
+++ b/pkgs/by-name/pq/pq-doctor/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pq-doctor";
-  version = "0.20.1";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "fakiolinho";
     repo = "pq-doctor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dwvEkVmGDKmzZWdTpm/9FiHl12+NGCSGEUpGHynyKk4=";
+    hash = "sha256-9X7I6c2l3eqnEp9gq+F1IsadROskgwj7XRA6pyYdI84=";
   };
 
-  cargoHash = "sha256-VTfQfN/b21tKTBOwqfFIlRv26tugAGjpB3uHNfyrFu0=";
+  cargoHash = "sha256-sS0R7Hmt/TsYtRfARSzWoCd1i447sCDslgms46EtHns=";
 
   __structuredAttrs = true;
 
