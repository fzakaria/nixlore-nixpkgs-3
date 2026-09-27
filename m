From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_11: 11.27.0 -> 11.29.1
Date: Sun, 27 Sep 2026 20:24:14 +0000
Message-ID: <567627.patch.c437b9198f1d@nixpkgs.nixlore.dev>
In-Reply-To: <567627@nixpkgs.nixlore.dev>
References: <567627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567627/commits/c437b9198f1dc7afde847a0f4c616cf341747061
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 7f5df3a33832..374dcb8c5394 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -50,8 +50,8 @@ let
       hash = "sha256-xyn2U44AXSNIiZEEZv0cTESv+wso6obZP8+IqhrvppQ=";
     };
     "11" = {
-      version = "11.27.0";
-      hash = "sha256-QKMlFaJVB/jyJt+74lOA4vBTlEwuzGTAwcuYtBy7ke8=";
+      version = "11.29.1";
+      hash = "sha256-gNs8Vqk+kVJo6eD0TPmN9BvoEaABS8Abu5wacy/CEc8=";
     };
     "12" = {
       version = "12.9.0";
