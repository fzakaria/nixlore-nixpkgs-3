From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minio: 2017-09-29T19-16-56Z -> 2018-01-02T23-07-00Z
Date: Wed, 10 Jan 2018 21:52:02 +0000
Message-ID: <33724.patch.d2b5313a63ac@nixpkgs.nixlore.dev>
In-Reply-To: <33724@nixpkgs.nixlore.dev>
References: <33724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33724/commits/d2b5313a63acbef735b059bbd6e7672580095ad7
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contains security fixes (see: https://blog.minio.io/minio-release-jan-2nd-2018-security-advisory-ef0342a4ddba)
---
 pkgs/servers/minio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
index c9dfe9136df5..ab395223e847 100644
--- a/pkgs/servers/minio/default.nix
+++ b/pkgs/servers/minio/default.nix
@@ -3,11 +3,11 @@
 stdenv.mkDerivation rec {
   name = "minio-${version}";
 
-  version = "2017-09-29T19-16-56Z";
+  version = "2018-01-02T23-07-00Z";
 
   src = fetchurl {
     url = "https://github.com/minio/minio/archive/RELEASE.${version}.tar.gz";
-    sha256 = "1h028gyfvyh5x6k4fsj4s64sgzqy7jgln6kvs27bnxzigj6dp2wx";
+    sha256 = "1a4x14pn5dp6cclpkfd72wbn3xzp3dmxxbjgkcgn3s5w83qmsvv9";
   };
 
   buildInputs = [ go ];
