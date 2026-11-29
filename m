From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] atlauncher: 3.4.43.0 -> 3.4.43.1
Date: Sun, 29 Nov 2026 22:47:09 +0000
Message-ID: <595266.patch.6811371b5f16@nixpkgs.nixlore.dev>
In-Reply-To: <595266@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266/commits/6811371b5f16ba32e73f23f282d2edd8c05e5238
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129224709.HhKa3iywfhCm-FV0Nxug_Bs9dax1Dql2PqXM9CTInx0@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/at/atlauncher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index 1ab655bf9373..10622189beff 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "atlauncher";
-  version = "3.4.43.0";
+  version = "3.4.43.1";
 
   src = fetchFromGitHub {
     owner = "ATLauncher";
     repo = "ATLauncher";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Oi4vznVNLRyxeFcHFFCiJeDfN0cYPqbHQTkWuLshd4g=";
+    hash = "sha256-6XTPPGzCBfbpM7XOLCseW7c4P8V5Df9YQ6dvhNszXzo=";
   };
 
   patches = [
