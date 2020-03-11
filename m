From: "timds" <timds_pub@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] zxcvbn-dvorak: unmark as broken
Date: Wed, 11 Mar 2020 21:42:20 +0000
Message-ID: <82345.patch.c2dcdea8c686@nixpkgs.nixlore.dev>
In-Reply-To: <82345@nixpkgs.nixlore.dev>
References: <82345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82345/commits/c2dcdea8c68631fc15ec837d0df7def2b66d0676
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index ecea6586e7df..c5f23ed60c7e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -10962,4 +10962,3 @@ broken-packages:
   - ztar
   - zuramaru
   - Zwaluw
-  - zxcvbn-dvorak
