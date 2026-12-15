From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] circuit-artist: 1.0.5-unstable-2026-07-07 -> 1.0.5-unstable-2026-12-16
Date: Tue, 15 Dec 2026 12:43:34 +0000
Message-ID: <602756.patch.238aeca2bca4@nixpkgs.nixlore.dev>
In-Reply-To: <602756@nixpkgs.nixlore.dev>
References: <602756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602756/commits/238aeca2bca46c7f8c5252661e872c29546c6cd8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215124334.rdQPHnCfynikHqCkEC4a6zKRnQPtWVcXWjCdBCMzZxA@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ci/circuit-artist/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/circuit-artist/package.nix b/pkgs/by-name/ci/circuit-artist/package.nix
index f9a04a845edd..c55152e55435 100644
--- a/pkgs/by-name/ci/circuit-artist/package.nix
+++ b/pkgs/by-name/ci/circuit-artist/package.nix
@@ -12,14 +12,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "circuit-artist";
-  version = "1.0.5-unstable-2026-07-07";
+  version = "1.0.5-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "lets-all-be-stupid-forever";
     repo = "circuit-artist";
     fetchSubmodules = true;
-    rev = "abfbbcaea303b457c9fe7e4750096b262f0b9038";
-    hash = "sha256-LZL4yO4vN2QJb23LEj8kQ5zavnCqc3TMMZ9vm3dv5dM=";
+    rev = "e804e7f1d8b2f27031a2c1aad7b35104af17e304";
+    hash = "sha256-WY8gY3IqXqcUqEyxYKqJ2hpVmXpe88eWlM4nxwFHmV4=";
   };
 
   __structuredAttrs = true;
