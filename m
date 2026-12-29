From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utf8cpp: 5.0.1 -> 5.0.2
Date: Tue, 29 Dec 2026 14:46:30 +0000
Message-ID: <608953.patch.ca5273c6da32@nixpkgs.nixlore.dev>
In-Reply-To: <608953@nixpkgs.nixlore.dev>
References: <608953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608953/commits/ca5273c6da3289a9e2e08eaea31fac8662d5c13d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utf8cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ut/utf8cpp/package.nix b/pkgs/by-name/ut/utf8cpp/package.nix
index 14b969fca7fa..98592ef01699 100644
--- a/pkgs/by-name/ut/utf8cpp/package.nix
+++ b/pkgs/by-name/ut/utf8cpp/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "utf8cpp";
-  version = "5.0.1";
+  version = "5.0.2";
 
   src = fetchFromGitHub {
     owner = "nemtrif";
     repo = "utfcpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ot19wW+8B3G5+2BmG3T6ET7uaCkV5+FFwatPt5gUXkE=";
+    hash = "sha256-uQwdrOzQTORycxOwussT7kyPHaFW+ddpJ0p8k9dTjqI=";
   };
 
   nativeBuildInputs = [ cmake ];
