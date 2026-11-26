From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcbor: 0.14.1 -> 0.15.2
Date: Thu, 26 Nov 2026 13:32:14 +0000
Message-ID: <593630.patch.f8ebef5fa8c5@nixpkgs.nixlore.dev>
In-Reply-To: <593630@nixpkgs.nixlore.dev>
References: <593630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593630/commits/f8ebef5fa8c5f6b530c8facfda62d0faa9d5fd16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcbor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcbor/package.nix b/pkgs/by-name/li/libcbor/package.nix
index 1b2135c91254..475aa027d3ad 100644
--- a/pkgs/by-name/li/libcbor/package.nix
+++ b/pkgs/by-name/li/libcbor/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcbor";
-  version = "0.14.1";
+  version = "0.15.2";
 
   src = fetchFromGitHub {
     owner = "PJK";
     repo = "libcbor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oGhmuKLqkdtnVFDKTUUEX0futgDHIudSQMTUXirWShY=";
+    hash = "sha256-ZDGSuH0c1SrGzlPwHZs4HIeZOO/lsEKSRmc86a5a74A=";
   };
 
   outputs = [
