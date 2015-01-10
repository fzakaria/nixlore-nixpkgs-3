From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] remove libvlc, unused package
Date: Sat, 10 Jan 2015 15:14:00 +0000
Message-ID: <5690.patch.6ce4ea5482d9@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/6ce4ea5482d981438d2b22d80341bbd58a7658bb
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ttuegel

(cherry picked from commit aaf998f604823b9bfb46ce0c193536235a0cf5f2)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39d38775fbda..9c29d8064e2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11091,8 +11091,6 @@ let
     ffmpeg = ffmpeg_2_3;
   };
 
-  libvlc = vlc.override { onlyLibVLC = true; };
-
   vmpk = callPackage ../applications/audio/vmpk { };
 
   vnstat = callPackage ../applications/networking/vnstat { };
