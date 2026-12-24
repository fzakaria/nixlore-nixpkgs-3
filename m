From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perplexity-mcp: 0-unstable-2026-12-12 -> 0-unstable-2026-12-22
Date: Thu, 24 Dec 2026 17:01:03 +0000
Message-ID: <606977.patch.d2baeb91a8ca@nixpkgs.nixlore.dev>
In-Reply-To: <606977@nixpkgs.nixlore.dev>
References: <606977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606977/commits/d2baeb91a8ca91b6da9b780c580b12f2df852efa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perplexity-mcp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/perplexity-mcp/package.nix b/pkgs/by-name/pe/perplexity-mcp/package.nix
index 60821bb13934..dc6dfad6dd14 100644
--- a/pkgs/by-name/pe/perplexity-mcp/package.nix
+++ b/pkgs/by-name/pe/perplexity-mcp/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "perplexity-mcp";
-  version = "0-unstable-2026-12-12";
+  version = "0-unstable-2026-12-22";
 
   src = fetchFromGitHub {
     owner = "perplexityai";
     repo = "modelcontextprotocol";
-    rev = "6986216d51d2028f34625cf65055e04f0d5e7096";
-    hash = "sha256-nGuKYbqXPKwvhY2VNxIco3+IVdwIvF1zGa8H8Jqf5Q0=";
+    rev = "9d0b780b66126195eae88c7faac497df422721b1";
+    hash = "sha256-IyPEq4dECGEf3FhDPQLizTmydx0Krv3A7RQb+JiL5tI=";
   };
 
-  npmDepsHash = "sha256-o/IQAIPrvprH+DIsoPZklXdWs6oPh0lQbidJJUddunc=";
+  npmDepsHash = "sha256-h9RBNYvIckD2Ya0XDcjlfawL8CHIypzpzpw6Pt18+7w=";
 
   passthru = {
     updateScript = nix-update-script {
