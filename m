From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-icon-theme: 2016-07-07 -> 2016-11-22
Date: Wed, 07 Dec 2016 19:12:37 +0000
Message-ID: <20982.patch.a634fe83a32b@nixpkgs.nixlore.dev>
In-Reply-To: <20982@nixpkgs.nixlore.dev>
References: <20982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20982/commits/a634fe83a32b57ebd3e98bfa69d314d0b8770958
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/arc-icon-theme/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/icons/arc-icon-theme/default.nix b/pkgs/data/icons/arc-icon-theme/default.nix
index 760329a94bfa..91e379de223a 100644
--- a/pkgs/data/icons/arc-icon-theme/default.nix
+++ b/pkgs/data/icons/arc-icon-theme/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation rec {
   name = "${package-name}-${version}";
   package-name = "arc-icon-theme";
-  version = "2016-07-07";
+  version = "2016-11-22";
 
   src = fetchFromGitHub {
     owner = "horst3180";
     repo = package-name;
-    rev = "664c05e723ac2971feb123d7baca3d298248e7f9";
-    sha256 = "10vicnrv2v7y4capvllaz9x3nzjkjj9fs1dspjjjg6if3gcif7m4";
+    rev = "55a575386a412544c3ed2b5617a61f842ee4ec15";
+    sha256 = "1ch3hp08qri93510hypzz6m2x4xgg2h15wvnhjwh1x1s1b7jvxjd";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
