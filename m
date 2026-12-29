From: =?utf-8?q?Richard_Tich=C3=BD?= <tichy@artify.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openttd: add artifycz as maintainer
Date: Tue, 29 Dec 2026 03:08:07 +0000
Message-ID: <608788.patch.f01fe9638055@nixpkgs.nixlore.dev>
In-Reply-To: <608788@nixpkgs.nixlore.dev>
References: <608788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608788/commits/f01fe9638055df6beb49c3869a3a5e1de50ec4db
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index a4cae5954236..87c9431b8520 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -189,6 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://cdn.openttd.org/openttd-releases/${finalAttrs.version}/changelog.md";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
+      artifycz
       jcumming
       fpletz
       magicquark
