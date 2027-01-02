From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opustags: 1.10.1 -> 1.10.2
Date: Sat, 02 Jan 2027 13:29:40 +0000
Message-ID: <610563.patch.7b8c213c9603@nixpkgs.nixlore.dev>
In-Reply-To: <610563@nixpkgs.nixlore.dev>
References: <610563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610563/commits/7b8c213c96036c611d241d2d29c021a152737487
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opustags/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opustags/package.nix b/pkgs/by-name/op/opustags/package.nix
index 2ad8c0916199..f4d055b3d894 100644
--- a/pkgs/by-name/op/opustags/package.nix
+++ b/pkgs/by-name/op/opustags/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opustags";
-  version = "1.10.1";
+  version = "1.10.2";
 
   src = fetchFromGitHub {
     owner = "fmang";
     repo = "opustags";
     rev = finalAttrs.version;
-    sha256 = "sha256-0lo+4VMYXGwXUuRxU1xZRxzlUQ4o4n/CDHXDM27FK44=";
+    sha256 = "sha256-v3ayDwR+IHqWoWzu3UiRvvXlT3OlZ174WkY3KdfXD/o=";
   };
 
   nativeBuildInputs = [
