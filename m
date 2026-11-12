From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-docs: 6.1.1 -> 6.1.1-preprod
Date: Thu, 12 Nov 2026 09:41:55 +0000
Message-ID: <587091.patch.1b9071b48f5c@nixpkgs.nixlore.dev>
In-Reply-To: <587091@nixpkgs.nixlore.dev>
References: <587091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587091/commits/1b9071b48f5c73fcb78be7b87875697849106d83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-docs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index ace3e1e9d3c9..1fe2b19071fb 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -11,7 +11,7 @@
   yarnConfigHook,
 }:
 let
-  version = "6.1.1";
+  version = "6.1.1-preprod";
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
