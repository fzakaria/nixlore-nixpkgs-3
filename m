From: "Marios Fakiolas" <m.fakiolas@hotmail.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] pq-doctor: 0.53.0 -> 0.56.0
Date: Fri, 18 Dec 2026 16:20:41 +0000
Message-ID: <604279.patch.29d99a1bc646@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279/commits/29d99a1bc646c2faef215a0a10909b9f2032deb3
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162041.9H7t3Fe13VWIzZ0mf0RAvOG3weZaFAKnOTKwqRRaMRI@z>

---
 pkgs/by-name/pq/pq-doctor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pq/pq-doctor/package.nix b/pkgs/by-name/pq/pq-doctor/package.nix
index 02f8b56b396c..5597ee89cfa6 100644
--- a/pkgs/by-name/pq/pq-doctor/package.nix
+++ b/pkgs/by-name/pq/pq-doctor/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pq-doctor";
-  version = "0.53.0";
+  version = "0.56.0";
 
   src = fetchFromGitHub {
     owner = "fakiolinho";
     repo = "pq-doctor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vt+luI+chSw0Oi7D6DS3b779emi1Pe62NzMR6sSwaac=";
+    hash = "sha256-9nufuZUDqcFof33YajCKOpLuJdzVehsw8ZqgapWbRkk=";
   };
 
-  cargoHash = "sha256-sVpozrIYVqnsCwRJAZ9wIX8fLJTSLUsyZerhAjKE7g4=";
+  cargoHash = "sha256-fokG3e/x4BEBv7Yrk6lceo5SYyJCgWkJxobPPMwPBxo=";
 
   __structuredAttrs = true;
 
