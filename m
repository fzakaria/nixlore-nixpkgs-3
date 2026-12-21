From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 90/90] nixos/release-combined: add nixosTests.wrappers
Date: Mon, 21 Dec 2026 11:51:55 +0000
Message-ID: <605470.patch.e19e04c492c1@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470/commits/e19e04c492c1680243abaf794f114bf627b3a9a6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 308a674c1072..f38a45ede65b 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -190,6 +190,7 @@ rec {
         (onFullSupported "nixos.tests.switchTest-units")
         (onFullSupported "nixos.tests.switchTest-user")
         (onFullSupported "nixos.tests.udisks2")
+        (onFullSupported "nixos.tests.wrappers")
         (onFullSupported "nixos.tests.xfce")
         (onFullSupported "nixpkgs.emacs")
         (onFullSupported "nixpkgs.jdk")
