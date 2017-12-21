From: "Alex Brandt" <alunduil@alunduil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add alunduil as maintainer for haskell packages
Date: Thu, 21 Dec 2017 03:03:17 +0000
Message-ID: <32921.patch.ca7d54c1a140@nixpkgs.nixlore.dev>
In-Reply-To: <32921@nixpkgs.nixlore.dev>
References: <32921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32921/commits/ca7d54c1a1400675d3c0ae04de52474783026f87
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding myself, alunduil, as a maintainer on network-uri-json and
siren-json.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index dd76732e0a8f..f117e407dd48 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2753,6 +2753,8 @@ package-maintainers:
     - lambdabot
   alunduil:
     - collection-json
+    - network-uri-json
+    - siren-json
 
 dont-distribute-packages:
   # hard restrictions that really belong into meta.platforms
