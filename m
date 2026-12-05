From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/72] rPackages.vegdata: fix build
Date: Sat, 05 Dec 2026 20:28:53 +0000
Message-ID: <598093.patch.70ba7965fae6@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/70ba7965fae6058c8fc7dc5c996c40867e60fa54
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202853.TcuQMTykbmsmqVUCvv0BJ3AUlXf85pZwkyoLzeR9860@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 8fc9d3b73129..0d2c111c9f27 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2219,6 +2219,7 @@ let
     "systemPipeShiny"
     "tabs"
     "teal_code"
+    "vegdata"
     "wppi"
     # keep-sorted end
   ];
