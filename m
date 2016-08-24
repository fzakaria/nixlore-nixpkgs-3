From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: revert default back to go_1_6
Date: Wed, 24 Aug 2016 17:36:42 +0000
Message-ID: <17967.patch.b0f16a920deb@nixpkgs.nixlore.dev>
In-Reply-To: <17967@nixpkgs.nixlore.dev>
References: <17967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17967/commits/b0f16a920deb954c7dc8daf60624a553fcc17046
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f5115159985..5d0797b2a34b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4750,7 +4750,7 @@ in
     inherit (darwin.apple_sdk.frameworks) Security Foundation;
   };
 
-  go = self.go_1_7;
+  go = self.go_1_6;
 
   go-repo-root = callPackage ../development/tools/go-repo-root { };
 
