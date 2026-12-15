From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ly: add maintainer evanwporter
Date: Tue, 15 Dec 2026 14:38:49 +0000
Message-ID: <602794.patch.de4434c597b2@nixpkgs.nixlore.dev>
In-Reply-To: <602794@nixpkgs.nixlore.dev>
References: <602794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602794/commits/de4434c597b24e5b3a6fb4ebdb75decd5e030f0c
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/ly/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index d0faaa2a2223..b8326148b9b4 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -72,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "ly";
     maintainers = with lib.maintainers; [
       zacharyarnaise
+      evanwporter
     ];
     platforms =
       lib.platforms.linux ++ lib.platforms.freebsd ++ lib.platforms.netbsd ++ lib.platforms.openbsd;
