From: "William R. Arellano" <warellano@stackbuilders.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] hapistrano: remove package from broken
Date: Fri, 22 Nov 2019 11:34:01 +0000
Message-ID: <73913.patch.c17f724cc5be@nixpkgs.nixlore.dev>
In-Reply-To: <73913@nixpkgs.nixlore.dev>
References: <73913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73913/commits/c17f724cc5beee0f26d4ba33c70e99345149755c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index a81bf6a29233..885bdc34b56e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5314,7 +5314,6 @@ broken-packages:
   - hans
   - hans-pcap
   - haphviz
-  - hapistrano
   - happindicator
   - happindicator3
   - happlets
