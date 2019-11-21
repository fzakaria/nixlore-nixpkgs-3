From: "Vadim-Valdis Yudaev" <judaew@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] keybase: add license
Date: Thu, 21 Nov 2019 04:46:01 +0000
Message-ID: <73849.patch.b568b813d818@nixpkgs.nixlore.dev>
In-Reply-To: <73849@nixpkgs.nixlore.dev>
References: <73849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73849/commits/b568b813d818bf5c39963589730af56c5de768a8
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See issue: https://github.com/NixOS/nixpkgs/issues/43716
---
 pkgs/tools/security/keybase/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
index 4a68348c68d2..97c8ffb89484 100644
--- a/pkgs/tools/security/keybase/default.nix
+++ b/pkgs/tools/security/keybase/default.nix
@@ -36,5 +36,6 @@ buildGoPackage rec {
     description = "The Keybase official command-line utility and service.";
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ carlsverre np rvolosatovs ];
+    license = licenses.bsd3;
   };
 }
