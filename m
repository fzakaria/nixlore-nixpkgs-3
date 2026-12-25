From: "Jonah Aberle" <15862601+jonahaberle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asunder: add wrapGAppsHook3
Date: Fri, 25 Dec 2026 21:19:16 +0000
Message-ID: <607401.patch.0174fa99324c@nixpkgs.nixlore.dev>
In-Reply-To: <607401@nixpkgs.nixlore.dev>
References: <607401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607401/commits/0174fa99324c7c706a1aa73de9a6f0a942bb1de5
X-GitHub-Login: jonahaberle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/as/asunder/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/as/asunder/package.nix b/pkgs/by-name/as/asunder/package.nix
index 31bb09cb0179..d5289f632b56 100644
--- a/pkgs/by-name/as/asunder/package.nix
+++ b/pkgs/by-name/as/asunder/package.nix
@@ -8,6 +8,7 @@
   libcddb,
   intltool,
   pkg-config,
+  wrapGAppsHook3,
   cdparanoia,
   mp3Support ? false,
   lame,
@@ -52,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     intltool
     makeWrapper
     pkg-config
+    wrapGAppsHook3
   ];
   buildInputs = [
     gtk3
