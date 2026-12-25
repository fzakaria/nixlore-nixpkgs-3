From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handbrake: fix ffmpeg build
Date: Fri, 25 Dec 2026 23:33:59 +0000
Message-ID: <607442.patch.f8e8ab276225@nixpkgs.nixlore.dev>
In-Reply-To: <607442@nixpkgs.nixlore.dev>
References: <607442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607442/commits/f8e8ab276225d09327cc28c143d813856da55859
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is upstream in ffmpeg 8.1.4.
---
 pkgs/by-name/ha/handbrake/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 3168578f6116..2fea659d1fd2 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -152,7 +152,6 @@ let
       "${src}/contrib/ffmpeg/A22-fix-d3d11-static-pool-size-error.patch"
       "${src}/contrib/ffmpeg/A23-movenc-set-the-chapters-track-language-to-the-same-a.patch"
       "${src}/contrib/ffmpeg/A24-movenc-use-version-2-audio-descriptor-for-2-channels.patch"
-      "${src}/contrib/ffmpeg/A26-avformat-movenc-fix-mov_create_dvd_sub_decoder_speci.patch"
     ];
   });
 
