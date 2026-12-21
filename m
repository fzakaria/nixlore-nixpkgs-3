From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/tests/wrappers: adopt
Date: Mon, 21 Dec 2026 11:50:33 +0000
Message-ID: <605470.patch.47144db14e4b@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470/commits/47144db14e4bd2c2f1dca6ca4cf49e7fa25d8f7b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221115033.ISEFitOCI2443r29LTzeBwcL7Uh1wtgszcGNSCtNiJc@z>

---
 nixos/tests/wrappers.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/wrappers.nix b/nixos/tests/wrappers.nix
index 83c155fce1b0..5bff5f79ec37 100644
--- a/nixos/tests/wrappers.nix
+++ b/nixos/tests/wrappers.nix
@@ -38,6 +38,8 @@ in
 {
   name = "wrappers";
 
+  meta.maintainers = with lib.maintainers; [ grimmauld ];
+
   nodes.machine =
     { lib, pkgs, ... }:
     {
