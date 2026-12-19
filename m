From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomplate: 5.3.1 -> 5.3.2
Date: Sat, 19 Dec 2026 05:08:44 +0000
Message-ID: <604518.patch.6b0d1a3bf4a4@nixpkgs.nixlore.dev>
In-Reply-To: <604518@nixpkgs.nixlore.dev>
References: <604518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604518/commits/6b0d1a3bf4a46fb063be72dd25f7199ecf92b100
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomplate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gomplate/package.nix b/pkgs/by-name/go/gomplate/package.nix
index 05e99ebcfa19..8ce164924613 100644
--- a/pkgs/by-name/go/gomplate/package.nix
+++ b/pkgs/by-name/go/gomplate/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomplate";
-  version = "5.3.1";
+  version = "5.3.2";
 
   src = fetchFromGitHub {
     owner = "hairyhenderson";
     repo = "gomplate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A42ibBugkSFaaihFjio5tXFDKhNNRlC15+Ze+JHpamk=";
+    hash = "sha256-cCa+i56lveGiNRS/O+0T/8TR1k5BRM2j4qlGlwktTbU=";
   };
 
-  vendorHash = "sha256-9PfAmh2+gGBGThY+KuECEJv7FAPVZ4GwuS14mz5s0es=";
+  vendorHash = "sha256-XPuHKPvV7w/r/aIvXplTTFx7P0qHgoM4PtqGVhMR4lw=";
 
   ldflags = [
     "-s"
