From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topgrade: 18.0.0 -> 18.1.0
Date: Fri, 01 Jan 2027 00:44:03 +0000
Message-ID: <610003.patch.a7580447f76e@nixpkgs.nixlore.dev>
In-Reply-To: <610003@nixpkgs.nixlore.dev>
References: <610003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610003/commits/a7580447f76e092eaa3e271325aa59db371b0a07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topgrade/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/topgrade/package.nix b/pkgs/by-name/to/topgrade/package.nix
index 9e5a63c9acd7..5be06cbf0f56 100644
--- a/pkgs/by-name/to/topgrade/package.nix
+++ b/pkgs/by-name/to/topgrade/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "topgrade";
-  version = "18.0.0";
+  version = "18.1.0";
 
   src = fetchFromGitHub {
     owner = "topgrade-rs";
     repo = "topgrade";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mgt4adhsbbMWtVCeB3DO843Hkwj8j1PK1j2MMJ5z+d0=";
+    hash = "sha256-DQCLcCdtg5WnU4o8Ula/p+8TwbZZfDiY89zSvuzFWik=";
   };
 
-  cargoHash = "sha256-YftPxkmmAs5LsmUQ2PlO0ozQXpKBQSnnpwOVvBlwADg=";
+  cargoHash = "sha256-yPmq0OFxRfnbv6x8wNmkFFbsqc1cNFcvCSkgHXXjXZ0=";
 
   nativeBuildInputs = [
     installShellFiles
