From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rapidfuzz-cpp: 4.2.0 -> 4.3.0
Date: Fri, 01 Jan 2027 08:01:50 +0000
Message-ID: <610076.patch.b1d11fcecda2@nixpkgs.nixlore.dev>
In-Reply-To: <610076@nixpkgs.nixlore.dev>
References: <610076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610076/commits/b1d11fcecda25cecf078fe678c468ab433757148
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101080150.kI0JNQ5vLASm_fi_KK0pMscdeJMmC7C0v8D-a4oNOlc@z>

Diff: https://github.com/rapidfuzz/rapidfuzz-cpp/compare/v4.2.0...v4.3.0

Changelog: https://github.com/rapidfuzz/rapidfuzz-cpp/blob/v4.3.0/CHANGELOG.md
---
 pkgs/by-name/ra/rapidfuzz-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rapidfuzz-cpp/package.nix b/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
index 070a21f21cee..441053af04dd 100644
--- a/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
+++ b/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rapidfuzz-cpp";
-  version = "4.2.0";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "rapidfuzz-cpp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fo6HZlgjsSVm4Oz8pfnhP1GTOQLBA6bnvXxK6FATCZk=";
+    hash = "sha256-392KDfTCUD/UDz6NaIewlR3tgYmrowjOhqllbkgjVJM=";
   };
 
   nativeBuildInputs = [
