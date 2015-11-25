From: "Wei-Ming Yang" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update builder.sh
Date: Wed, 25 Nov 2015 09:14:36 +0000
Message-ID: <11256.patch.3a205134fbf9@nixpkgs.nixlore.dev>
In-Reply-To: <11256@nixpkgs.nixlore.dev>
References: <11256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11256/commits/3a205134fbf98b53d5d4e9e47b19f44b84704b90
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix a incorrect name of environment variable
---
 pkgs/build-support/fetchfile/builder.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchfile/builder.sh b/pkgs/build-support/fetchfile/builder.sh
index b38e1927809a..b849491fc5ab 100644
--- a/pkgs/build-support/fetchfile/builder.sh
+++ b/pkgs/build-support/fetchfile/builder.sh
@@ -1,6 +1,6 @@
 source $stdenv/setup
 
-echo "copying $url into $out..."
+echo "copying $pathname into $out..."
 
 cp "$pathname" "$out" || exit 1
 
