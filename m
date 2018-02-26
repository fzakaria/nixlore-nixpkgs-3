From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeDesktopItem: genericName is not mandatory
Date: Mon, 26 Feb 2018 06:26:11 +0000
Message-ID: <35652.patch.9a8d1ab50f5c@nixpkgs.nixlore.dev>
In-Reply-To: <35652@nixpkgs.nixlore.dev>
References: <35652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35652/commits/9a8d1ab50f5c0352409ff9985bd107ca94e92299
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/make-desktopitem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
index f5b4e5af93a0..6ed1a80e5459 100644
--- a/pkgs/build-support/make-desktopitem/default.nix
+++ b/pkgs/build-support/make-desktopitem/default.nix
@@ -6,7 +6,7 @@
 , comment ? ""
 , terminal ? "false"
 , desktopName
-, genericName
+, genericName ? ""
 , mimeType ? ""
 , categories ? "Application;Other;"
 , startupNotify ? null
