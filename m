From: "Carlos Fernandez Sanz" <carlos@ccextractor.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update pkgs/development/libraries/libvmaf/default.nix
Date: Tue, 08 Oct 2019 01:15:30 +0000
Message-ID: <70692.patch.78105b50058c@nixpkgs.nixlore.dev>
In-Reply-To: <70692@nixpkgs.nixlore.dev>
References: <70692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70692/commits/78105b50058cffaf53228bd78a31eafcb70e8942
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/libraries/libvmaf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
index 0d40375f859d..a96e39ad7c56 100644
--- a/pkgs/development/libraries/libvmaf/default.nix
+++ b/pkgs/development/libraries/libvmaf/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, autoconf, automake, intltool, libtool, pkgconfig }:
+{ stdenv, fetchFromGitHub, autoconf, automake, intltool, libtool, pkgconfig }:
 
 stdenv.mkDerivation rec {
   pname = "libvmaf";
