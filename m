From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] atlauncher: 3.4.43.0 -> 3.4.43.1
Date: Tue, 15 Dec 2026 15:37:28 +0000
Message-ID: <602818.patch.f14ce09d75a7@nixpkgs.nixlore.dev>
In-Reply-To: <602818@nixpkgs.nixlore.dev>
References: <602818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602818/commits/f14ce09d75a714a205214e64e65ac67f3aacd846
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 6811371b5f16ba32e73f23f282d2edd8c05e5238)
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
