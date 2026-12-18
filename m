From: "Chris Pick" <chris@chrispick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] delta: 0.24.0 -> 0.25.0
Date: Fri, 18 Dec 2026 19:42:55 +0000
Message-ID: <604369.patch.d4d453aae353@nixpkgs.nixlore.dev>
In-Reply-To: <604369@nixpkgs.nixlore.dev>
References: <604369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604369/commits/d4d453aae3538472ec48a36ae816445db2ad5b71
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index e3e1bf7f19c4..4b30cf02e75d 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "delta";
-  version = "0.24.0";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "dandavison";
     repo = "delta";
     tag = finalAttrs.version;
-    hash = "sha256-tciWJMIpaGKJxe2BuX+ShaIbuoWif2FnOn6k0qZLiW4=";
+    hash = "sha256-EpqhbfRy5hY1x8RLrn0YjetHkyMmxK3bqrBkKExnrKs=";
   };
 
-  cargoHash = "sha256-2gniLNM9goN1zK9RzhqoXNH58rTCSagwiXwg+weWF54=";
+  cargoHash = "sha256-vZp85HmxWAf6SGhfuyBjNXxLgt9kDdWE7RQo+1J8TLg=";
 
   nativeBuildInputs = [
     installShellFiles
