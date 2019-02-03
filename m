From: "hhm" <heehooman+vcs-ci@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] B"H fix error
Date: Sun, 03 Feb 2019 22:10:16 +0000
Message-ID: <55141.patch.f2f1180c2226@nixpkgs.nixlore.dev>
In-Reply-To: <55141@nixpkgs.nixlore.dev>
References: <55141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55141/commits/f2f1180c22260cc55c01a214ba7a42795b5a9f10
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8821ce/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl8821ce/default.nix b/pkgs/os-specific/linux/rtl8821ce/default.nix
index c63b240a1350..4be462991223 100644
--- a/pkgs/os-specific/linux/rtl8821ce/default.nix
+++ b/pkgs/os-specific/linux/rtl8821ce/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     description = "Realtek rtl8821ce driver";
     homepage = "https://github.com/tomaspinho/rtl8821ce";
     license = licenses.gpl2;
-    platform = platforms.linux;
+    platforms = platforms.linux;
     maintainers = [ maintainers.hhm ];
   };
 }
