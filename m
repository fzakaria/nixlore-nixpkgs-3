From: "Jeff Simpson" <jeff@syncrodoka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added missing libxkbfile dependency to Slack
Date: Tue, 07 Mar 2017 02:01:43 +0000
Message-ID: <23579.patch.f36e95456f69@nixpkgs.nixlore.dev>
In-Reply-To: <23579@nixpkgs.nixlore.dev>
References: <23579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23579/commits/f36e95456f692872ef886c5cc13d3b09b3e50b62
X-GitHub-Login: fooblahblah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/instant-messengers/slack/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
index c01dbbb98b20..fa0c72f0ca05 100644
--- a/pkgs/applications/networking/instant-messengers/slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack/default.nix
@@ -26,6 +26,7 @@ let
     stdenv.cc.cc
     systemd
 
+    xorg.libxkbfile
     xorg.libX11
     xorg.libXcomposite
     xorg.libXcursor
