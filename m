From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixopsUnstable: 1.7pre2764_932bf43 -> 1.7pre2844_b7cac11
Date: Wed, 18 Sep 2019 01:30:51 +0000
Message-ID: <69000.patch.666ff34872ff@nixpkgs.nixlore.dev>
In-Reply-To: <69000@nixpkgs.nixlore.dev>
References: <69000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69000/commits/666ff34872ff3bef716323925b1e8a36825f2699
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nixops/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nixops/unstable.nix b/pkgs/tools/package-management/nixops/unstable.nix
index 94975807dea6..fd45f4a812a7 100644
--- a/pkgs/tools/package-management/nixops/unstable.nix
+++ b/pkgs/tools/package-management/nixops/unstable.nix
@@ -5,9 +5,9 @@
 # Then copy the URL to the tarball.
 
 callPackage ./generic.nix (rec {
-  version = "1.7pre2764_932bf43";
+  version = "1.7pre2844_b7cac11";
   src = fetchurl {
-    url = "https://hydra.nixos.org/build/92372343/download/2/nixops-${version}.tar.bz2";
-    sha256 = "f35bf81bf2805473ea54248d0ee92d163d00a1992f3f75d17e8cf430db1f9919";
+    url = "https://hydra.nixos.org/build/99910702/download/2/nixops-${version}.tar.bz2";
+    sha256 = "0fxvcbpf9xapl9qc4mcvmn18y1l4gsg43hcn88yzq0dmr5xw891f";
   };
 })
