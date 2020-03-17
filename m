From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser-bundle-bin: enable multimedia support by default
Date: Tue, 17 Mar 2020 20:51:11 +0000
Message-ID: <82807.patch.ceda3f40636c@nixpkgs.nixlore.dev>
In-Reply-To: <82807@nixpkgs.nixlore.dev>
References: <82807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82807/commits/ceda3f40636cb85a52095925a7cd7e2a411c01bb
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/tor-browser-bundle-bin/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index a8a426b61626..a160e9c5b5a5 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -28,7 +28,7 @@
 , apulse
 
 # Media support (implies audio support)
-, mediaSupport ? false
+, mediaSupport ? true
 , ffmpeg
 
 , gmp
