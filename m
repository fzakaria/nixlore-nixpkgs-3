From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: 1.9.0-Jumbo-1-unstable-2026-12-02 -> 1.9.0-Jumbo-1-unstable-2026-12-24
Date: Wed, 30 Dec 2026 02:24:40 +0000
Message-ID: <609247.patch.4809fedac080@nixpkgs.nixlore.dev>
In-Reply-To: <609247@nixpkgs.nixlore.dev>
References: <609247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609247/commits/4809fedac080facaf986988e3302068cbdf28e48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/john/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index db933addb51d..38e59c0a8d32 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation {
   pname = "john";
-  version = "1.9.0-Jumbo-1-unstable-2026-12-02";
+  version = "1.9.0-Jumbo-1-unstable-2026-12-24";
 
   src = fetchFromGitHub {
     owner = "openwall";
     repo = "john";
-    rev = "a83fc6f5a6a47293cb0eeb9d2ed15f66beafc5a3";
-    hash = "sha256-dCjI/lQaZKw7hybzCAJVKX6ZNlJkm8kQG8BJ8d6J6jU=";
+    rev = "e69301870493b823780c545ea41502a64eab11bf";
+    hash = "sha256-WFx/V7ARqBwnqYrd+Onx3d1u8+K61ADkMhEQ/x/KcpA=";
   };
 
   patches = lib.optionals withOpenCL [
