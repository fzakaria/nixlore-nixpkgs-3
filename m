From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimoji: 1.4.0 -> 2.0.0
Date: Mon, 21 Dec 2026 20:35:59 +0000
Message-ID: <605699.patch.ecf2b0cbbb27@nixpkgs.nixlore.dev>
In-Reply-To: <605699@nixpkgs.nixlore.dev>
References: <605699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605699/commits/ecf2b0cbbb273100de9f2093a410eac5d53112f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221203559.uSq6rcGKYw7C-LiB1gjW1E1aOoezzI-GE2MoOpBtrA0@z>

---
 pkgs/by-name/gi/gimoji/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gimoji/package.nix b/pkgs/by-name/gi/gimoji/package.nix
index 6352b07d1cf9..d30426f78853 100644
--- a/pkgs/by-name/gi/gimoji/package.nix
+++ b/pkgs/by-name/gi/gimoji/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gimoji";
-  version = "1.4.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "zeenix";
     repo = "gimoji";
     rev = finalAttrs.version;
-    hash = "sha256-YfKMawhoLyWXy37/qegpR4EuyrKPIEBxUmnIPtuJnxU=";
+    hash = "sha256-jqX4vP4Hewx2eD7x/5JmUU/yu8ocODkQFGGGfNbAs5Y=";
   };
 
-  cargoHash = "sha256-6RJj1DwZzRVQgExg5E4izrUeHtUdRAXcNQJPAAv3ya0=";
+  cargoHash = "sha256-RZ9F6V5+d4FQ27E/JMd9ij+gqelYBw8d+zd26n5Fpkc=";
 
   meta = {
     description = "Easily add emojis to your git commit messages";
