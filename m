From: "Svein Ove Aas" <svein@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Tue, 14 May 2019 13:36:32 +0000
Message-ID: <61491.patch.cd1edd3c8920@nixpkgs.nixlore.dev>
In-Reply-To: <61491@nixpkgs.nixlore.dev>
References: <61491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61491/commits/cd1edd3c8920baa6c4f2a4264c1f3bb712192e3e
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/adom/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/adom/default.nix b/pkgs/games/adom/default.nix
index 80d3ec1f533e..c309eac311f0 100644
--- a/pkgs/games/adom/default.nix
+++ b/pkgs/games/adom/default.nix
@@ -31,4 +31,3 @@ stdenv.mkDerivation rec {
     platforms = ["x86_64-linux"];
   };
 }
--------
