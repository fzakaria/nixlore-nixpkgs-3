From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/release-combined: add nixosTests.wrappers
Date: Mon, 21 Dec 2026 11:50:34 +0000
Message-ID: <605470.patch.725b76ec017a@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470/commits/725b76ec017ae52aae0205736c898251f21dad91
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
