From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-version: add -h parameter
Date: Wed, 13 Jul 2016 02:52:54 +0000
Message-ID: <16906.patch.004988580e83@nixpkgs.nixlore.dev>
In-Reply-To: <16906@nixpkgs.nixlore.dev>
References: <16906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16906/commits/004988580e832fa1f052c6fca7099359a807814d
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-version.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
index 0a302bf5ccce..77a1b458a342 100644
--- a/nixos/modules/installer/tools/nixos-version.sh
+++ b/nixos/modules/installer/tools/nixos-version.sh
@@ -1,7 +1,7 @@
 #! @shell@
 
 case "$1" in
-  --help)
+  -h|--help)
     exec man nixos-version
     exit 1
     ;;
