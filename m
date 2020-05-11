From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-direnv: add myself as maintainer
Date: Mon, 11 May 2020 07:42:46 +0000
Message-ID: <87584.patch.83e1be844ca5@nixpkgs.nixlore.dev>
In-Reply-To: <87584@nixpkgs.nixlore.dev>
References: <87584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87584/commits/83e1be844ca5b6a431f2ad278aa1ee0a5c19f115
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-direnv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
index 299550aa0cbf..cff7df1801f7 100644
--- a/pkgs/tools/misc/nix-direnv/default.nix
+++ b/pkgs/tools/misc/nix-direnv/default.nix
@@ -31,5 +31,6 @@ stdenv.mkDerivation rec {
     homepage    = "https://github.com/nix-community/nix-direnv";
     license     = licenses.mit;
     platforms   = platforms.unix;
+    maintainers = with maintainers; [ mic92 ];
   };
 }
