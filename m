From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rare: add changelog entry
Date: Mon, 28 Dec 2026 13:56:13 +0000
Message-ID: <608497.patch.2c05c02fae2f@nixpkgs.nixlore.dev>
In-Reply-To: <608497@nixpkgs.nixlore.dev>
References: <608497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608497/commits/2c05c02fae2fcd8b2c7bc5e4241d4342a0dd4f27
X-GitHub-Login: VlaDexa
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
