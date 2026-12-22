From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esp-generate: 2.0.0 -> 2.1.0
Date: Tue, 22 Dec 2026 17:40:41 +0000
Message-ID: <606047.patch.9944e56aab80@nixpkgs.nixlore.dev>
In-Reply-To: <606047@nixpkgs.nixlore.dev>
References: <606047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606047/commits/9944e56aab8087c0d4d4e26571e9cd63748aadf7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-generate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/esp-generate/package.nix b/pkgs/by-name/es/esp-generate/package.nix
index a52c664cf312..defc1f5eb153 100644
--- a/pkgs/by-name/es/esp-generate/package.nix
+++ b/pkgs/by-name/es/esp-generate/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "esp-generate";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "esp-rs";
     repo = "esp-generate";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PG6IryXm2ntp7A5lm9IOWtlH9uLvavHg9LBLvP57iGQ=";
+    hash = "sha256-wZZjowdDmj5ObyOsaNCQaqiyE/7lqyWalk4QgMTgDQI=";
   };
 
-  cargoHash = "sha256-v+IP/XChhgFNyFlt1IeIICKIvOpQBi/xId7qkPnPlcQ=";
+  cargoHash = "sha256-I6Cw+6E3FtWdIoPr8iiZoJfFqRczObyXLIIM036Pwpk=";
 
   nativeCheckInputs = [ gitMinimal ];
 
