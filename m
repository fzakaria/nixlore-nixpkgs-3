From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/88] rare: add changelog entry
Date: Sun, 04 Oct 2026 18:45:06 +0000
Message-ID: <570239.patch.2c05c02fae2f@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/2c05c02fae2fcd8b2c7bc5e4241d4342a0dd4f27
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rare/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
index a95b0d0e3ce5..83796fb091ec 100644
--- a/pkgs/by-name/ra/rare/package.nix
+++ b/pkgs/by-name/ra/rare/package.nix
@@ -64,6 +64,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "GUI for Legendary, an Epic Games Launcher open source alternative";
     homepage = "https://github.com/RareDevs/Rare";
+    changelog = "https://github.com/RareDevs/Rare/releases/${finalAttrs.version}";
     maintainers = with lib.maintainers; [ VlaDexa ];
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
