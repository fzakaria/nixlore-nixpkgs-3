From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nix-kernel: fix version
Date: Sun, 20 Dec 2026 01:05:12 +0000
Message-ID: <604880.patch.bc41873b362a@nixpkgs.nixlore.dev>
In-Reply-To: <604880@nixpkgs.nixlore.dev>
References: <604880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604880/commits/bc41873b362a024c1d676c9875ddaad2c3a1b47b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nix-kernel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nix-kernel/default.nix b/pkgs/development/python-modules/nix-kernel/default.nix
index fa3a5839b827..1709fce0859c 100644
--- a/pkgs/development/python-modules/nix-kernel/default.nix
+++ b/pkgs/development/python-modules/nix-kernel/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage {
   pname = "nix-kernel";
-  version = "unstable-2020-04-26";
+  version = "0-unstable-2020-05-27";
   pyproject = true;
 
   disabled = !isPy3k;
