From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toast: 0.48.0 -> 0.48.2
Date: Thu, 24 Dec 2026 22:31:43 +0000
Message-ID: <607069.patch.f0721735e74b@nixpkgs.nixlore.dev>
In-Reply-To: <607069@nixpkgs.nixlore.dev>
References: <607069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607069/commits/f0721735e74b6d612de01758f2446d9581995f0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toast/package.nix b/pkgs/by-name/to/toast/package.nix
index df787c83a7c2..207d1c54b785 100644
--- a/pkgs/by-name/to/toast/package.nix
+++ b/pkgs/by-name/to/toast/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "toast";
-  version = "0.48.0";
+  version = "0.48.2";
 
   src = fetchFromGitHub {
     owner = "stepchowfun";
     repo = "toast";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-bhKIJ1x4WQAPAMEyw12NmmDbnDYbucIz0U3/MdTfmP0=";
+    sha256 = "sha256-TjECUGUBZhm7cFPDkAjN5gV518qrQBDOup8FuhhVsuY=";
   };
 
-  cargoHash = "sha256-zo+KTtCJkCjG9j/VgUcnTZfRyJLj0C3BvKRREAjyeb8=";
+  cargoHash = "sha256-MaMXG7cRcfaVjjD7j0iXnbJCgXu8SO4NT2Qw7rsWaPQ=";
 
   checkFlags = [ "--skip=format::tests::code_str_display" ]; # fails
 
