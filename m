From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] webtorrent_desktop_bin: deactivate hydra build
Date: Sun, 24 Nov 2019 17:10:21 +0000
Message-ID: <74056.patch.c8b2425e1b88@nixpkgs.nixlore.dev>
In-Reply-To: <74056@nixpkgs.nixlore.dev>
References: <74056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74056/commits/c8b2425e1b88d5029a72ae9b60f392af9a814d95
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/webtorrent_desktop/binary.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/webtorrent_desktop/binary.nix b/pkgs/applications/video/webtorrent_desktop/binary.nix
index 24c17daa759d..31e94a310f09 100644
--- a/pkgs/applications/video/webtorrent_desktop/binary.nix
+++ b/pkgs/applications/video/webtorrent_desktop/binary.nix
@@ -84,5 +84,6 @@
       platforms = [
         "x86_64-linux"
       ];
+      hydraPlatforms = [ ];
     };
   }
