From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zoom-us: don't look for ZXMPPROOT.cer, no longer exists.
Date: Thu, 31 Jan 2019 00:58:57 +0000
Message-ID: <54969.patch.07adccb255a9@nixpkgs.nixlore.dev>
In-Reply-To: <54969@nixpkgs.nixlore.dev>
References: <54969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54969/commits/07adccb255a972db24b712ee1687e99887be37af
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't have an obvious replacement AFAICT?
---
 .../networking/instant-messengers/zoom-us/default.nix            | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index e73c9484184d..3ba772eb0bfa 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -49,7 +49,6 @@ in stdenv.mkDerivation {
       files = concatStringsSep " " [
         "*.pcm"
         "*.png"
-        "ZXMPPROOT.cer"
         "ZoomLauncher"
         "config-dump.sh"
         "timezones"
