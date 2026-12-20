From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vaultwarden.webvault: 2026.10.1+0 -> 2026.11.2+0
Date: Sun, 20 Dec 2026 21:27:46 +0000
Message-ID: <605225.patch.5ef7d46ef293@nixpkgs.nixlore.dev>
In-Reply-To: <605225@nixpkgs.nixlore.dev>
References: <605225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605225/commits/5ef7d46ef293511f1d2fc2a6b7782c47535c066c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vaultwarden/vw_web_builds/compare/v2026.10.1+0...v2026.11.2+0
---
 pkgs/by-name/va/vaultwarden/webvault.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
index 78ec2535c93f..68bcda895d64 100644
--- a/pkgs/by-name/va/vaultwarden/webvault.nix
+++ b/pkgs/by-name/va/vaultwarden/webvault.nix
@@ -10,7 +10,7 @@
 
 buildNpmPackage rec {
   pname = "vaultwarden-webvault";
-  version = "2026.10.0+1";
+  version = "2026.11.2+0";
 
   src = fetchFromGitHub {
     owner = "vaultwarden";
@@ -20,7 +20,7 @@ buildNpmPackage rec {
   };
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-6x1qc8cVuBdvZ2W133ajYOKpUz29qda5cECmNvlS9rg=";
+  npmDepsHash = "sha256-qvSiUTn+EJPmRB7ljT6NmGGzYvpbpiaufRHWUUpddOc=";
 
   nativeBuildInputs = [
     python3
