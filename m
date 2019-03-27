From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Update default.nix
Date: Wed, 27 Mar 2019 17:58:40 +0000
Message-ID: <58453.patch.c6ca0f863a17@nixpkgs.nixlore.dev>
In-Reply-To: <58453@nixpkgs.nixlore.dev>
References: <58453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58453/commits/c6ca0f863a1762ce28736899af306d46adf73c25
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 4be8322be383..5559a9d0086a 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -1,6 +1,6 @@
 {pkgs}:
 let
-  ghidra = pkgs.callPackage ./default.nix {};
+  ghidra = pkgs.callPackage ./ghidra.nix {};
 in
 {
   inherit ghidra;
