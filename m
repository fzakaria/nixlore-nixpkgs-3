From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-version: fix syntax error
Date: Wed, 13 Jul 2016 02:52:53 +0000
Message-ID: <16906.patch.982cf56fd9d4@nixpkgs.nixlore.dev>
In-Reply-To: <16906@nixpkgs.nixlore.dev>
References: <16906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16906/commits/982cf56fd9d46700554e0fedafeea687651ffe4a
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-version.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
index e4e4f5c446c8..0a302bf5ccce 100644
--- a/nixos/modules/installer/tools/nixos-version.sh
+++ b/nixos/modules/installer/tools/nixos-version.sh
@@ -4,6 +4,7 @@ case "$1" in
   --help)
     exec man nixos-version
     exit 1
+    ;;
   --hash|--revision)
     echo "@nixosRevision@"
     ;;
