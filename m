From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] selinux-refpolicy: use GitHub homepage
Date: Tue, 29 Dec 2026 04:37:55 +0000
Message-ID: <608802.patch.e9b428051dd9@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/e9b428051dd9cd0f004916c11f3d15f4d48af85b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/se/selinux-refpolicy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/selinux-refpolicy/package.nix b/pkgs/by-name/se/selinux-refpolicy/package.nix
index e57d9a84d808..6821df1919ca 100644
--- a/pkgs/by-name/se/selinux-refpolicy/package.nix
+++ b/pkgs/by-name/se/selinux-refpolicy/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "SELinux Reference Policy v2";
-    homepage = "http://userspace.selinuxproject.org";
+    homepage = "https://github.com/SELinuxProject/refpolicy";
     platforms = lib.platforms.linux;
     inherit (semodule-utils.meta) maintainers;
     license = lib.licenses.gpl2Only;
