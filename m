From: "Brandon Smith" <brandon@defensestorm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add libudev, which Ledger Live app requires
Date: Mon, 09 Jul 2018 23:42:50 +0000
Message-ID: <43269.patch.63ecb670e891@nixpkgs.nixlore.dev>
In-Reply-To: <43269@nixpkgs.nixlore.dev>
References: <43269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43269/commits/63ecb670e891a52c77286a4a399b7664ef839d9b
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/appimage-run/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/appimage-run/default.nix b/pkgs/tools/package-management/appimage-run/default.nix
index f6c4c25559e2..f673ba5f2d6b 100644
--- a/pkgs/tools/package-management/appimage-run/default.nix
+++ b/pkgs/tools/package-management/appimage-run/default.nix
@@ -62,6 +62,7 @@ buildFHSUserEnv {
     libcap
     SDL2
     libusb1
+    libudev
     dbus-glib
     libav
     atk
