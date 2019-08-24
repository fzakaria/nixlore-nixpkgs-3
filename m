From: "Eugene" <aethelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moc: disable curl support
Date: Sat, 24 Aug 2019 09:48:52 +0000
Message-ID: <67381.patch.a1a9554036f1@nixpkgs.nixlore.dev>
In-Reply-To: <67381@nixpkgs.nixlore.dev>
References: <67381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67381/commits/a1a9554036f1d4678a67b7fda28f9975490f2f67
X-GitHub-Login: eugenezastrogin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/moc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/moc/default.nix b/pkgs/applications/audio/moc/default.nix
index 3ed330cc7437..2cd65a9cc0f5 100644
--- a/pkgs/applications/audio/moc/default.nix
+++ b/pkgs/applications/audio/moc/default.nix
@@ -19,7 +19,7 @@
 , wavpackSupport ? true, wavpack
 # Misc
 , withffmpeg4 ? false, ffmpeg_4
-, curlSupport ? true, curl
+, curlSupport ? false, curl
 , samplerateSupport ? true, libsamplerate
 , withDebug ? false
 }:
