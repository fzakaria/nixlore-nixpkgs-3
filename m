From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluent-bit: 5.1.5 -> 5.2.3
Date: Mon, 30 Nov 2026 10:44:05 +0000
Message-ID: <595505.patch.25675363870c@nixpkgs.nixlore.dev>
In-Reply-To: <595505@nixpkgs.nixlore.dev>
References: <595505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595505/commits/25675363870cc0d24b026aee24e7930cc28455e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluent-bit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
index db7db89822f3..6b409c242ab7 100644
--- a/pkgs/by-name/fl/fluent-bit/package.nix
+++ b/pkgs/by-name/fl/fluent-bit/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluent-bit";
-  version = "5.1.5";
+  version = "5.2.3";
 
   src = fetchFromGitHub {
     owner = "fluent";
     repo = "fluent-bit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L76MOMlT9xKGwtdnwtA1+lrLa50NnCqCvUdR12X1oao=";
+    hash = "sha256-ZtdtPaVzOJSEIeRn6gFcknGDJ8M/G5oNL7jn+FE6o0Y=";
   };
 
   # The source build documentation covers some dependencies and CMake options.
