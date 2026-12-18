From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] editorconfig-checker: 4.0.2 -> 4.1.0
Date: Fri, 18 Dec 2026 16:53:06 +0000
Message-ID: <604305.patch.742a46fcaef0@nixpkgs.nixlore.dev>
In-Reply-To: <604305@nixpkgs.nixlore.dev>
References: <604305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604305/commits/742a46fcaef04992a77520f63bd83ba19a899959
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/editorconfig-checker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/editorconfig-checker/package.nix b/pkgs/by-name/ed/editorconfig-checker/package.nix
index e066d2398f17..9be04662b838 100644
--- a/pkgs/by-name/ed/editorconfig-checker/package.nix
+++ b/pkgs/by-name/ed/editorconfig-checker/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "editorconfig-checker";
-  version = "4.0.2";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "editorconfig-checker";
     repo = "editorconfig-checker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-clahBJTjfUIMn4D6OxZDXtQ+nnjuExQsuxI/lp0AYrs=";
+    hash = "sha256-TdTM/j13RAg8sLSppFWPMpzcwTvRQGdYjXLLl/JX2Vk=";
   };
 
-  vendorHash = "sha256-DufIXNRFuQ+qymKeAaPNB4j8CS6M1FU3p8V9sPOWmCI=";
+  vendorHash = "sha256-yMe+2Vg3YsKCib6EDC4gscgQn/gKROgsL6Su4j44YP4=";
 
   # Tests run on source and don't expect vendor dir.
   doCheck = false;
