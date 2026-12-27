From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] croc: 11.7.3 -> 11.7.5
Date: Sun, 27 Dec 2026 21:08:38 +0000
Message-ID: <608219.patch.c381f1208506@nixpkgs.nixlore.dev>
In-Reply-To: <608219@nixpkgs.nixlore.dev>
References: <608219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608219/commits/c381f1208506ddb11cca760b49a2129ebc0ca1bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/croc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index 71e3edd01be5..610f824401ce 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -11,16 +11,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "croc";
-  version = "11.7.3";
+  version = "11.7.5";
 
   src = fetchFromGitHub {
     owner = "schollz";
     repo = "croc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xpbPyK9sfl0A4xDZVsYaSDWLPXtggTHiXkphDXErDhk=";
+    hash = "sha256-IMt8qjvrwxpj7SUP4W5SavWVSO4qiYnOtBtSlWO3NCM=";
   };
 
-  vendorHash = "sha256-z0mlWklq4CBFP9ZEg7wNs4Cg5Hf2LhxJq0AYZ/NSnBU=";
+  vendorHash = "sha256-Hbq9vJJp5jFlYMQdDiDvh64+szNiuwJ7qHlGh/YqtHU=";
 
   subPackages = [ "." ];
 
