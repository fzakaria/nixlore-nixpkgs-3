From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: 4.0.2 -> 4.0.4
Date: Tue, 22 Dec 2026 22:04:13 +0000
Message-ID: <606168.patch.aacabd954058@nixpkgs.nixlore.dev>
In-Reply-To: <606168@nixpkgs.nixlore.dev>
References: <606168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606168/commits/aacabd954058b76dbfeeee8fe2d8f813dbf41537
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unityhub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 868937ac2b3f..5c842c8e27c4 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unityhub";
-  version = "4.0.2";
+  version = "4.0.4";
 
   src = fetchurl {
     url = "https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/pool/main/u/unity/unityhub_amd64/UnityHubSetup-${finalAttrs.version}-amd64.deb";
-    hash = "sha256-znhNgMzlEXs4fJYxDTMiMnpU1eb8TbocGHTxedNBCCw=";
+    hash = "sha256-g+fs+Htijh3Mqx4/CQkO8Nfdd31wX2H/hDDlcYnSQAk=";
   };
 
   nativeBuildInputs = [
