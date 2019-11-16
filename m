From: "Vadim-Valdis Yudaev" <judaew@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] keybase: add license
Date: Sat, 16 Nov 2019 01:33:38 +0000
Message-ID: <73480.patch.b568b813d818@nixpkgs.nixlore.dev>
In-Reply-To: <73480@nixpkgs.nixlore.dev>
References: <73480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73480/commits/b568b813d818bf5c39963589730af56c5de768a8
X-GitHub-Login: judaew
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
