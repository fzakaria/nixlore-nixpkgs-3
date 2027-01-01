From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muparser: 2.3.5 -> 2.4.0
Date: Fri, 01 Jan 2027 09:13:11 +0000
Message-ID: <610088.patch.067784fa3357@nixpkgs.nixlore.dev>
In-Reply-To: <610088@nixpkgs.nixlore.dev>
References: <610088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610088/commits/067784fa33570b9ad64c81c15b09e9a33bbe759e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muparser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/muparser/package.nix b/pkgs/by-name/mu/muparser/package.nix
index e9ea748a2476..cf28589f8bb8 100644
--- a/pkgs/by-name/mu/muparser/package.nix
+++ b/pkgs/by-name/mu/muparser/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "muparser";
-  version = "2.3.5";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "beltoforion";
     repo = "muparser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CE3xgJr2RNsNMrj8Cf6xd/pD9M1OlHEclTW6xZV5X30=";
+    hash = "sha256-qOrhWJf9WyM5OxoqTSQDQIz8SpT02t1Q6vVxstHPsJ8=";
   };
 
   postPatch = ''
