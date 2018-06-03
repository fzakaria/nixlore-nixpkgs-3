From: "Devon Stewart" <blast@hardchee.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhall 1.14.0/dhall-json 1.2.0
Date: Sun, 03 Jun 2018 07:49:26 +0000
Message-ID: <41404.patch.3b571395d16d@nixpkgs.nixlore.dev>
In-Reply-To: <41404@nixpkgs.nixlore.dev>
References: <41404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41404/commits/3b571395d16d486f09d3a30533a0202266eb372f
X-GitHub-Login: blast-hardcheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New language features and language clarifications over the past few
months means the behaviour of these packages when installed from
source/homebrew is significantly different than what's available in Nix.
---
 .../haskell-modules/configuration-hackage2nix.yaml            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 64f0056a7ff9..b90d55fb2d81 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -483,8 +483,8 @@ default-package-overrides:
   - deque ==0.2.1
   - deriving-compat ==0.4.2
   - descriptive ==0.9.4
-  - dhall ==1.11.1
-  - dhall-json ==1.0.13
+  - dhall ==1.14.0
+  - dhall-json ==1.2.0
   - dice ==0.1
   - dictionaries ==0.2.0.4
   - Diff ==0.3.4
