From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tparse: 0.20.0 -> 0.20.1
Date: Mon, 21 Dec 2026 18:58:25 +0000
Message-ID: <605655.patch.b38cfdb31cb0@nixpkgs.nixlore.dev>
In-Reply-To: <605655@nixpkgs.nixlore.dev>
References: <605655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605655/commits/b38cfdb31cb0203973ef542535b591090bc7ecf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tparse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tp/tparse/package.nix b/pkgs/by-name/tp/tparse/package.nix
index ad969ba6a3a5..37c25d20b5db 100644
--- a/pkgs/by-name/tp/tparse/package.nix
+++ b/pkgs/by-name/tp/tparse/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tparse";
-  version = "0.20.0";
+  version = "0.20.1";
 
   src = fetchFromGitHub {
     owner = "mfridman";
     repo = "tparse";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ecq5OHNXQOkTyNZ2bvP4hBuIdWT/TkUQoXxHGqf69+A=";
+    hash = "sha256-NTu9DWWm1FEM/cE14pAIyOxsV8Ah3ilstbZs98otEVw=";
   };
 
-  vendorHash = "sha256-dV6roD9wTEiRmKAnAgbgGYrf7emwOI3AAFoEDiNnVZE=";
+  vendorHash = "sha256-FjmBjtgbOYYuMTgVzuHoiCmRxBkF9bIsQqNpVlRZaFo=";
 
   ldflags = [
     "-s"
