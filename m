From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yap: 8.0.2-unstable-2026-10-28 -> 8.0.2-unstable-2026-12-20
Date: Mon, 28 Dec 2026 19:35:43 +0000
Message-ID: <608628.patch.a9b23779f6d9@nixpkgs.nixlore.dev>
In-Reply-To: <608628@nixpkgs.nixlore.dev>
References: <608628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608628/commits/a9b23779f6d9ce2bbea62cfc2e4bf50bec146218
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yap/package.nix b/pkgs/by-name/ya/yap/package.nix
index fb0e3dfef3c2..76f3cc9a1d8e 100644
--- a/pkgs/by-name/ya/yap/package.nix
+++ b/pkgs/by-name/ya/yap/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "yap";
-  version = "8.0.2-unstable-2026-10-28";
+  version = "8.0.2-unstable-2026-12-20";
 
   src = fetchFromGitHub {
     owner = "vscosta";
     repo = "yap";
-    rev = "18cee3ed23055912414ec906d63971da919f8e28";
-    hash = "sha256-NSeQqtiGg0HCC48zjTa4ddsL2eLOXmdGRQ5FA/k7iL4=";
+    rev = "ad75b1a5044697b118cb418aba18f4ab70d549bc";
+    hash = "sha256-1A1m3z1IRz/8IDqWXexLjG75hHB6eEUJ6DbSrJkRCzo=";
   };
 
   nativeBuildInputs = [
