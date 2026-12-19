From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-panel-colorizer: 8.2.0 -> 8.3.0
Date: Sat, 19 Dec 2026 14:34:52 +0000
Message-ID: <604683.patch.25edd652b937@nixpkgs.nixlore.dev>
In-Reply-To: <604683@nixpkgs.nixlore.dev>
References: <604683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604683/commits/25edd652b9373e1ffbf1c35a6a2366fd657a50b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasma-panel-colorizer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
index ab531cd9b4ab..c9dc0a3458e1 100644
--- a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
+++ b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
@@ -19,13 +19,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "plasma-panel-colorizer";
-  version = "8.2.0";
+  version = "8.3.0";
 
   src = fetchFromGitHub {
     owner = "luisbocanegra";
     repo = "plasma-panel-colorizer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j2Urc6gEu3W5ScmQmHDoP2azlvb8njtXbecUricrJS8=";
+    hash = "sha256-g7czjRErVbpKXnT7RcBh4IOdTuBW8WO9HSIc7aZFOaE=";
   };
 
   nativeBuildInputs = [
