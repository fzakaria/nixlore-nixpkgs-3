From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Libsystem: implement 04194521 for i386
Date: Fri, 03 Mar 2017 05:40:33 +0000
Message-ID: <23432.patch.10930e37198f@nixpkgs.nixlore.dev>
In-Reply-To: <23432@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432/commits/10930e37198fbca84b80f38b4818ebc13bb7bccb
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only changes to system_kernel_symbols need to be applied.

Original commit title:
Fix Darwin stdenv to work on 10.13
---
 .../apple-source-releases/Libsystem/system_kernel_symbols_i386  | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386
index 14131d81ea2d..f82d8b4935a3 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols_i386
@@ -406,7 +406,6 @@ _fsync$NOCANCEL$UNIX2003
 _fsync$UNIX2003
 _ftruncate
 _futimes
-_get_dp_control_port
 _getattrlist
 _getattrlist$UNIX2003
 _getattrlistat
@@ -908,7 +907,6 @@ _sendmsg_x
 _sendto
 _sendto$NOCANCEL$UNIX2003
 _sendto$UNIX2003
-_set_dp_control_port
 _setattrlist
 _setattrlist$UNIX2003
 _setaudit
