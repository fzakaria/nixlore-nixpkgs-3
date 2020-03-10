From: "timds" <timds_pub@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] zxcvbn-dvorak: unmark as broken
Date: Tue, 10 Mar 2020 08:57:14 +0000
Message-ID: <82225.patch.807a5e852f01@nixpkgs.nixlore.dev>
In-Reply-To: <82225@nixpkgs.nixlore.dev>
References: <82225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82225/commits/807a5e852f019a7e8e13a119f09a38156b8a66e3
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 61abd7cff6dc..3895e489bf59 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -10962,4 +10962,3 @@ broken-packages:
   - ztar
   - zuramaru
   - Zwaluw
-  - zxcvbn-dvorak
