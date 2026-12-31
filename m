From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sv-lang: 12.2 -> 12.3
Date: Thu, 31 Dec 2026 10:31:23 +0000
Message-ID: <609776.patch.00ab669f2a12@nixpkgs.nixlore.dev>
In-Reply-To: <609776@nixpkgs.nixlore.dev>
References: <609776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609776/commits/00ab669f2a12063193c92b485c51499d257cf654
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MikePopoloski/slang/compare/v12.2...v12.3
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
