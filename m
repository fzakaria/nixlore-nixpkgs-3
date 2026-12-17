From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] rapidfuzz-cpp: 3.4.0 -> 4.0.0
Date: Thu, 17 Dec 2026 22:36:30 +0000
Message-ID: <603980.patch.441893a4f7e3@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/441893a4f7e3f060c6d29cee13e4dbf5107267de
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223630.-T2PyCwu_vyks7ish32oEPRRlFiY8BIex1Qmja_oHOk@z>

Diff: https://github.com/rapidfuzz/rapidfuzz-cpp/compare/v3.4.0...v4.0.0

Changelog: https://github.com/rapidfuzz/rapidfuzz-cpp/blob/v4.0.0/CHANGELOG.md
---
 pkgs/by-name/ra/rapidfuzz-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rapidfuzz-cpp/package.nix b/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
index 2d05ee25d20f..bb249db92a6b 100644
--- a/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
+++ b/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rapidfuzz-cpp";
-  version = "3.4.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "rapidfuzz-cpp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7VM3rPkPdKQsTZfu5y3M+5sp3MWcLMpz3YrZfPTByzY=";
+    hash = "sha256-KUeL2RvKsctr5nGjCsTJHAGJ5vt6YiMbbgtt2IngjfI=";
   };
 
   nativeBuildInputs = [
