From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] linuxPackages.rtl88x2bu: 0-unstable-2026-12-04 -> 0-unstable-2026-12-31
Date: Fri, 28 Aug 2026 20:54:46 +0000
Message-ID: <557507.patch.fdac41bbb3ae@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/fdac41bbb3aef36b0c041726da4c6bc772fd6790
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205446.xfJ5IxS1A5ENjfYhwzybmKXHtEPrNXMHLQ1Y4tK_qx0@z>

The new upstream commit adds support for Linux 7.4 (cfg80211 key_type
argument in the key callbacks).

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index 3e5e8b63fc3d..0c2afb5b94f6 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "rtl88x2bu";
-  version = "0-unstable-2026-12-04";
+  version = "0-unstable-2026-12-31";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "RinCat";
     repo = "RTL88x2BU-Linux-Driver";
-    rev = "dbbd779cd59bcb65c2dd8e88182de810d27be1fd";
-    hash = "sha256-J8dOZbwuoR0SEYr0MY7SZhOoqSwD5pFdfuAdoF91ihs=";
+    rev = "3575fc412fdde42124169e00821f6bc1b1118eab";
+    hash = "sha256-cYhJd5ocZJvXDi7AxJKaXL+OGfe4o7LW1vtw90B7hvM=";
   };
 
   prePatch = ''
