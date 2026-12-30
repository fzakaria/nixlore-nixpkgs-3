From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cista: 0.16 -> 0.17
Date: Wed, 30 Dec 2026 06:39:48 +0000
Message-ID: <609311.patch.8adcd5a5fde0@nixpkgs.nixlore.dev>
In-Reply-To: <609311@nixpkgs.nixlore.dev>
References: <609311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609311/commits/8adcd5a5fde04b06eeef8cb9ff14d00f3f9e0fa9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cista/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cista/package.nix b/pkgs/by-name/ci/cista/package.nix
index 40783c997a40..f24077cb76f9 100644
--- a/pkgs/by-name/ci/cista/package.nix
+++ b/pkgs/by-name/ci/cista/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cista";
-  version = "0.16";
+  version = "0.17";
 
   src = fetchFromGitHub {
     owner = "felixguendling";
     repo = "cista";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q7IDQckFa/iMZ/f3Bim/yWyKCGqsNxJJ5C9PTToFZYI=";
+    hash = "sha256-WJZFEWYn76pevKA4L6XTf1oaX7R64nXoSC2803FNf38=";
   };
 
   nativeBuildInputs = [ cmake ];
