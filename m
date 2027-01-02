From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nightcap: 0.7.0 -> 0.7.4
Date: Sat, 02 Jan 2027 03:16:17 +0000
Message-ID: <610409.patch.f4f66ebbf0bd@nixpkgs.nixlore.dev>
In-Reply-To: <610409@nixpkgs.nixlore.dev>
References: <610409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610409/commits/f4f66ebbf0bd062d6c6ad1feff0be13e8e47e068
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nightcap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
index 79fdee63f5e0..2313bf64d9fd 100644
--- a/pkgs/by-name/ni/nightcap/package.nix
+++ b/pkgs/by-name/ni/nightcap/package.nix
@@ -34,7 +34,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nightcap";
-  version = "0.7.0";
+  version = "0.7.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "CoderDayton";
     repo = "nightcap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5i3evzYayCLXQB9NbIsAGOx6G0hXSh1iqKjYtHUg99A=";
+    hash = "sha256-GNvV4voIvoYq9vEDXoo9DVn4M2jwbbvK3Ch/nIRzKm8=";
     fetchSubmodules = true;
   };
 
