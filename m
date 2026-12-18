From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apl387: 2026-11-24 -> 2026-12-18
Date: Fri, 18 Dec 2026 03:12:56 +0000
Message-ID: <604040.patch.88900016931e@nixpkgs.nixlore.dev>
In-Reply-To: <604040@nixpkgs.nixlore.dev>
References: <604040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604040/commits/88900016931ecf96bdc4fee648a6a7c4eef62361
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apl387/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apl387/package.nix b/pkgs/by-name/ap/apl387/package.nix
index cf68669874c4..c2be78e6ed22 100644
--- a/pkgs/by-name/ap/apl387/package.nix
+++ b/pkgs/by-name/ap/apl387/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "apl387";
-  version = "2026-11-24";
+  version = "2026-12-18";
 
   src = fetchFromGitHub {
     owner = "dyalog";
     repo = "APL387";
     tag = finalAttrs.version;
-    hash = "sha256-IHxkt/plfdKm2PO60kRpxbtKbgkewOMYCumT993alwk=";
+    hash = "sha256-KjLXZ1eJfhaq/P58Ahn+jkPRBeaKGTrlHParsiaVkP0=";
   };
 
   nativeBuildInputs = [
