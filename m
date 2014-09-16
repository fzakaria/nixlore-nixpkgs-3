From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed URL in bashmount package.
Date: Tue, 16 Sep 2014 06:59:07 +0000
Message-ID: <4112.patch.cc664a46407f@nixpkgs.nixlore.dev>
In-Reply-To: <4112@nixpkgs.nixlore.dev>
References: <4112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4112/commits/cc664a46407fa20f216bda7322a57810e2b3e6f1
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bashmount/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/bashmount/default.nix b/pkgs/tools/filesystems/bashmount/default.nix
index 115b689adbc8..0c8119edff18 100644
--- a/pkgs/tools/filesystems/bashmount/default.nix
+++ b/pkgs/tools/filesystems/bashmount/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "3.2.0";
 
   src = fetchurl {
-    url = "https://github/jamielinux/bashmount/archive/${version}.tar.gz";
+    url = "https://github.com/jamielinux/bashmount/archive/${version}.tar.gz";
     sha256 = "08ncksz8xl0qg5y5qf64b9adfnsg6769wf5bw8lv8q0zjbhjiwrj";
   };
 
