From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sv-lang: 12.2 -> 12.3
Date: Tue, 22 Dec 2026 16:01:44 +0000
Message-ID: <606014.patch.381d32be98ca@nixpkgs.nixlore.dev>
In-Reply-To: <606014@nixpkgs.nixlore.dev>
References: <606014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606014/commits/381d32be98cac2151dc091a7904b7d6930ecd92d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/sv-lang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index 799369b81b65..af9a979cf587 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sv-lang";
-  version = "12.2";
+  version = "12.3";
 
   src = fetchFromGitHub {
     owner = "MikePopoloski";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l0Me0m/x6iaRF8js8laWhqY3DarZdRDrG02wydzLegk=";
+    hash = "sha256-NX0F7l4ECgtuubnW40kQndPF0nU5Tl5uX6zh3WafDlo=";
   };
 
   cmakeFlags = [
