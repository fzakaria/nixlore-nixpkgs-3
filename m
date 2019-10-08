From: "Carlos Fernandez Sanz" <carlos@ccextractor.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update default.nix
Date: Tue, 08 Oct 2019 01:15:29 +0000
Message-ID: <70692.patch.ba84c16ec580@nixpkgs.nixlore.dev>
In-Reply-To: <70692@nixpkgs.nixlore.dev>
References: <70692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70692/commits/ba84c16ec5806e95c81fbb3c231be2d9217847b1
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvmaf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
index bfddd58148eb..0d40375f859d 100644
--- a/pkgs/development/libraries/libvmaf/default.nix
+++ b/pkgs/development/libraries/libvmaf/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = "https://github.com/Netflix/vmaf";
     description = "Perceptual video quality assessment based on multi-method fusion (VMAF).";
-    platforms = stdenv.lib.platforms.linux;
+    platforms = platforms.linux;
     license = licenses.asl20;
     maintainers = [ maintainers.cfsmp3 ];
   };
