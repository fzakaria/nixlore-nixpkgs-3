From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trompeloeil: 49 -> 50
Date: Wed, 16 Dec 2026 12:56:51 +0000
Message-ID: <603192.patch.fc981b6ed411@nixpkgs.nixlore.dev>
In-Reply-To: <603192@nixpkgs.nixlore.dev>
References: <603192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603192/commits/fc981b6ed411a69ea42e45835eb9d2f286ca6379
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216125651.aWU74MLDaB1ZwI5owHF8yd44muZ_GsS3J0uWB47ESPs@z>

---
 pkgs/by-name/tr/trompeloeil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trompeloeil/package.nix b/pkgs/by-name/tr/trompeloeil/package.nix
index 78381dc212c7..6908bf2c1ddd 100644
--- a/pkgs/by-name/tr/trompeloeil/package.nix
+++ b/pkgs/by-name/tr/trompeloeil/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trompeloeil";
-  version = "49";
+  version = "50";
 
   src = fetchFromGitHub {
     owner = "rollbear";
     repo = "trompeloeil";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-AyTBHsPYaruq0jadifVqOs80YZ5xwajHdHgMINl3i1Q=";
+    sha256 = "sha256-Dsx62vzt87pB3AfGiNC1X55wcyo9ruajRaA2J25P4Qs=";
   };
 
   nativeBuildInputs = [ cmake ];
