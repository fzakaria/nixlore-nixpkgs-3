From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] par-lang: 0-unstable-2026-12-08 -> 0-unstable-2026-12-19
Date: Sat, 19 Dec 2026 20:16:20 +0000
Message-ID: <604787.patch.196d48c76ce5@nixpkgs.nixlore.dev>
In-Reply-To: <604787@nixpkgs.nixlore.dev>
References: <604787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604787/commits/196d48c76ce5f47ec86d8733493eb2fa2e9de87c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par-lang/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/par-lang/package.nix b/pkgs/by-name/pa/par-lang/package.nix
index 0aaf811d9a4a..b265da840c3e 100644
--- a/pkgs/by-name/pa/par-lang/package.nix
+++ b/pkgs/by-name/pa/par-lang/package.nix
@@ -21,16 +21,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "par-lang";
-  version = "0-unstable-2026-12-08";
+  version = "0-unstable-2026-12-19";
 
   src = fetchFromGitHub {
     owner = "par-team";
     repo = "par-lang";
-    rev = "78f58f8627b3f390e1250759d1bfc1fc52a5acea";
-    hash = "sha256-EyYTqvLL/uJ+CfvBTAqfl6KpBqbtvOXru8/6oboqark=";
+    rev = "2dc1c6231aa67c3ec4137664f5858dd2b18db5c4";
+    hash = "sha256-Y7qgKIZB7ZqSF5uqONQch8RU6wgPXTS9m2TLHRWsypM=";
   };
 
-  cargoHash = "sha256-9+iNzC+1n3UT5NBo8ZuutAr0Z7iQPqIKgLD2FWwC10g=";
+  cargoHash = "sha256-28C4NRrmRob/OAc5/1kNf0FpegC22i7PVgw+rH22bCI=";
 
   nativeBuildInputs = [
     pkg-config
