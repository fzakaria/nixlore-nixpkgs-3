From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-tui: 1.6.2 -> 1.6.3
Date: Tue, 29 Dec 2026 21:56:15 +0000
Message-ID: <609154.patch.96c7fa0b368c@nixpkgs.nixlore.dev>
In-Reply-To: <609154@nixpkgs.nixlore.dev>
References: <609154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609154/commits/96c7fa0b368cd4f8b321031d90b846adc6aa9f25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
index f364328bc3ad..73e6455c01dc 100644
--- a/pkgs/by-name/je/jellyfin-tui/package.nix
+++ b/pkgs/by-name/je/jellyfin-tui/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jellyfin-tui";
-  version = "1.6.2";
+  version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "dhonus";
     repo = "jellyfin-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eIyji92B1o/kIrtNvipjpCJ28fDVMHvOEbcKEiILge4=";
+    hash = "sha256-VSYMW7q244GPCEaGKvdi8pD+bnHLy9TowQqjwQJLJZ0=";
   };
 
-  cargoHash = "sha256-iIC7lzee8x807Wewj53rObD63GeS6fa5w4P5WL5nJ4I=";
+  cargoHash = "sha256-U6N8Lnn7VV5ipbVVnKOYcGd0YmbI1Q9y2/Tcmj9dM8o=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
