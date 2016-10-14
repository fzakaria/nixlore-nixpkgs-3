From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-icon-theme: 2016-06-06 -> 2016-07-07
Date: Fri, 14 Oct 2016 10:58:09 +0000
Message-ID: <19549.patch.2817e7356875@nixpkgs.nixlore.dev>
In-Reply-To: <19549@nixpkgs.nixlore.dev>
References: <19549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19549/commits/2817e73568757b81c0d9b206c9df4fb2d66babca
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/arc-icon-theme/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/icons/arc-icon-theme/default.nix b/pkgs/data/icons/arc-icon-theme/default.nix
index 07900eebeefa..760329a94bfa 100644
--- a/pkgs/data/icons/arc-icon-theme/default.nix
+++ b/pkgs/data/icons/arc-icon-theme/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation rec {
   name = "${package-name}-${version}";
   package-name = "arc-icon-theme";
-  version = "2016-06-06";
+  version = "2016-07-07";
 
   src = fetchFromGitHub {
     owner = "horst3180";
     repo = package-name;
-    rev = "69da5eed0761237fd287ea2fc95c708353ccc332";
-    sha256 = "04ym3ix2cpjh1q7lwvhl578pv41mn9zsadlsygl0nck8yd22widq";
+    rev = "664c05e723ac2971feb123d7baca3d298248e7f9";
+    sha256 = "10vicnrv2v7y4capvllaz9x3nzjkjj9fs1dspjjjg6if3gcif7m4";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
