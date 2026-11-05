From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] osdlyrics: 0.6.1 -> 0.6.2
Date: Thu, 05 Nov 2026 21:31:07 +0000
Message-ID: <583792.patch.d00cc5d5cc43@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/d00cc5d5cc437cc7c86c5155600e815cf06e8570
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osdlyrics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osdlyrics/package.nix b/pkgs/by-name/os/osdlyrics/package.nix
index 9e10ca0fabb9..3759e2b69775 100644
--- a/pkgs/by-name/os/osdlyrics/package.nix
+++ b/pkgs/by-name/os/osdlyrics/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osdlyrics";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "osdlyrics";
     repo = "osdlyrics";
     tag = finalAttrs.version;
-    hash = "sha256-POQMCNjVIG4iuOKPteIp0pPmT6MMLyQifoXyn3dav68=";
+    hash = "sha256-3t6CrjFe0Z5PU9+oaiUjpsJomlnL7kRWOaJgoBVD6wk=";
   };
 
   nativeBuildInputs = [
