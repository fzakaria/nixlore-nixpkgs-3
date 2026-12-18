From: "Marios Fakiolas" <m.fakiolas@hotmail.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] pq-doctor: 0.56.0 -> 0.57.0
Date: Fri, 18 Dec 2026 16:20:42 +0000
Message-ID: <604279.patch.e3800c2f12d7@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279/commits/e3800c2f12d74368a99f44466b4a0aded9cde937
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162042.FX9aw6VC_8k4Ej3UJgdwoO548W862yfxOKNNr36p5GA@z>

---
 pkgs/by-name/pq/pq-doctor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pq/pq-doctor/package.nix b/pkgs/by-name/pq/pq-doctor/package.nix
index 5597ee89cfa6..4579b0abac6a 100644
--- a/pkgs/by-name/pq/pq-doctor/package.nix
+++ b/pkgs/by-name/pq/pq-doctor/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pq-doctor";
-  version = "0.56.0";
+  version = "0.57.0";
 
   src = fetchFromGitHub {
     owner = "fakiolinho";
     repo = "pq-doctor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9nufuZUDqcFof33YajCKOpLuJdzVehsw8ZqgapWbRkk=";
+    hash = "sha256-RtC4FZZYJFj4YlCU5hguZtkr98awOYBOkDMe2Tki7dc=";
   };
 
-  cargoHash = "sha256-fokG3e/x4BEBv7Yrk6lceo5SYyJCgWkJxobPPMwPBxo=";
+  cargoHash = "sha256-LttB/T3hDu/nvFo5XWI0Bc2ZZ02eky6Wbmzv2D25Suc=";
 
   __structuredAttrs = true;
 
