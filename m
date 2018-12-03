From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fetchurl: keep one ftp KDE mirror
Date: Mon, 03 Dec 2018 22:25:23 +0000
Message-ID: <51480.patch.20528fd1462f@nixpkgs.nixlore.dev>
In-Reply-To: <51480@nixpkgs.nixlore.dev>
References: <51480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51480/commits/20528fd1462f2431fc39cf7584c31bb12798e87c
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index ad921c82908a..2d29728dd955 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -78,6 +78,7 @@ rec {
     http://mirrors.mit.edu/kde/
     https://mirrors.ustc.edu.cn/kde/
     http://ftp.funet.fi/pub/mirrors/ftp.kde.org/pub/kde/
+    ftp://ftp.kde.org/pub/kde/
   ];
 
   # Gentoo files.
