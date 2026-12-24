From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xvfb: fix typo
Date: Thu, 24 Dec 2026 18:40:26 +0000
Message-ID: <606994.patch.be25950a5986@nixpkgs.nixlore.dev>
In-Reply-To: <606994@nixpkgs.nixlore.dev>
References: <606994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606994/commits/be25950a59863aeaca8d0bf1cbbcbbc58554b23d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xvfb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
index 99c9f950dde9..5c75dba7846f 100644
--- a/pkgs/by-name/xv/xvfb/package.nix
+++ b/pkgs/by-name/xv/xvfb/package.nix
@@ -114,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
       it acts exactly like any other X display server, serving requests and sending events and
       errors as appropriate. However, no output is shown. This virtual server does not require the
       computer it is running on to have any kind of graphics adapter, a screen or any input device.
-      Is is primarily used for testing.
+      It is primarily used for testing.
     '';
     inherit (xorg-server.meta)
       homepage
