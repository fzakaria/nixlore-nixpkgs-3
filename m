From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyme: 3.0.2 -> 3.1.0
Date: Mon, 21 Dec 2026 12:58:39 +0000
Message-ID: <605514.patch.26470d2e0e0f@nixpkgs.nixlore.dev>
In-Reply-To: <605514@nixpkgs.nixlore.dev>
References: <605514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605514/commits/26470d2e0e0f225f1a3b605aa3dfea5f5a25799c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cy/cyme/package.nix b/pkgs/by-name/cy/cyme/package.nix
index 3d9e40439de1..6547666dae14 100644
--- a/pkgs/by-name/cy/cyme/package.nix
+++ b/pkgs/by-name/cy/cyme/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cyme";
-  version = "3.0.2";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "tuna-f1sh";
     repo = "cyme";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7+7OGG++UmUfSut/P5HWbim7dAw+dT9FxvNxkpBJciI=";
+    hash = "sha256-g/v9Bp/+nDAU0gYK1YCggpTjFdHPY+aYw8cMKu9lriA=";
   };
 
-  cargoHash = "sha256-nnZ0vquGARZ/JlUVBVPzPpwSBYdmZ2bjOMx6fQe1jis=";
+  cargoHash = "sha256-XY+94ue56zLExp1ApR+tviIgMSDti63sHZM3O/BW38o=";
 
   nativeBuildInputs = [
     pkg-config
