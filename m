From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] utf8cpp: 5.0.1 -> 5.0.2
Date: Thu, 31 Dec 2026 11:25:54 +0000
Message-ID: <609787.patch.ca5273c6da32@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/ca5273c6da3289a9e2e08eaea31fac8662d5c13d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112554.z2ZjcZr2UqRbMNFcdS2te8gVHzmNlrhPDuXWZb32tZM@z>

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
