From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/os-specific/linux/lsb-release/lsb_release.sh
Date: Wed, 03 Jul 2019 18:14:35 +0000
Message-ID: <64258.patch.f92d52b61427@nixpkgs.nixlore.dev>
In-Reply-To: <64258@nixpkgs.nixlore.dev>
References: <64258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64258/commits/f92d52b61427459c2b1fe98b363e50d898660de7
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: David Kleuker <davidak@users.noreply.github.com>
---
 pkgs/os-specific/linux/lsb-release/lsb_release.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/lsb-release/lsb_release.sh b/pkgs/os-specific/linux/lsb-release/lsb_release.sh
index a1468106b101..cff8e16468db 100644
--- a/pkgs/os-specific/linux/lsb-release/lsb_release.sh
+++ b/pkgs/os-specific/linux/lsb-release/lsb_release.sh
@@ -93,7 +93,7 @@ done
 if [[ -e /etc/os-release ]]; then
   . /etc/os-release
 else
-  echo "/etc/os-release is not present.  Aborting" >&2
+  echo "/etc/os-release is not present. Aborting" >&2
   exit 1
 fi
 
