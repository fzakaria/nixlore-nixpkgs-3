From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrutiny: 0.10.0 -> 0.11.0
Date: Wed, 23 Dec 2026 12:35:17 +0000
Message-ID: <606393.patch.65df3bcf58a7@nixpkgs.nixlore.dev>
In-Reply-To: <606393@nixpkgs.nixlore.dev>
References: <606393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606393/commits/65df3bcf58a7ef088698e78b5463dfd212d39e4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrutiny/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
index 8f051e51b1d2..fa7e883da725 100644
--- a/pkgs/by-name/sc/scrutiny/package.nix
+++ b/pkgs/by-name/sc/scrutiny/package.nix
@@ -33,13 +33,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "scrutiny";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "AnalogJ";
     repo = "scrutiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cJpn2FPbv/sEuleU9GUZiYl3mi6r6TuVJb117PJv1lo=";
+    hash = "sha256-59Yo4b7NgpOMqpSh9VN+YZRGKDknPd+m5mk8KCBjco4=";
   };
 
   subPackages = "webapp/backend/cmd/scrutiny";
