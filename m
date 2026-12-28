From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switchres: 2.2.2 -> 2.2.3
Date: Mon, 28 Dec 2026 19:03:07 +0000
Message-ID: <608615.patch.1aa2f179a00f@nixpkgs.nixlore.dev>
In-Reply-To: <608615@nixpkgs.nixlore.dev>
References: <608615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608615/commits/1aa2f179a00f66fa96ff5f7c57772e7df5803b39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switchres/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/switchres/package.nix b/pkgs/by-name/sw/switchres/package.nix
index b94b4c353754..ad2eaae4a2a2 100644
--- a/pkgs/by-name/sw/switchres/package.nix
+++ b/pkgs/by-name/sw/switchres/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "switchres";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "antonioginer";
     repo = "switchres";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jHMZuROSmRhCKb0AV3t1WUJZMOnB4ahx+ZcrWRFmTrM=";
+    hash = "sha256-qjFudRXcuHiAvjwwsOKwZRi9jiZb06rYINmHsUB1I2Q=";
   };
 
   nativeBuildInputs = [
