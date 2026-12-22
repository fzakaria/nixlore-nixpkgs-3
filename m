From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.altcha: add changelog
Date: Tue, 22 Dec 2026 00:31:41 +0000
Message-ID: <605782.patch.e64c447e0ddf@nixpkgs.nixlore.dev>
In-Reply-To: <605782@nixpkgs.nixlore.dev>
References: <605782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605782/commits/e64c447e0ddfafd85a174833c45b1bbf62caef91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/altcha/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/altcha/default.nix b/pkgs/development/python-modules/altcha/default.nix
index 01bc66e208c4..5bbfee698e0b 100644
--- a/pkgs/development/python-modules/altcha/default.nix
+++ b/pkgs/development/python-modules/altcha/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Lightweight Python library for creating and verifying ALTCHA challenges";
     homepage = "https://github.com/altcha-org/altcha-lib-py";
+    changelog = "https://github.com/altcha-org/altcha-lib-py/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ erictapen ];
   };
