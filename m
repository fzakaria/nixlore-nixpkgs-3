From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-mcp: 3.4.1 -> 3.7.1
Date: Tue, 01 Dec 2026 01:02:37 +0000
Message-ID: <595894.patch.efc7140ee8c3@nixpkgs.nixlore.dev>
In-Reply-To: <595894@nixpkgs.nixlore.dev>
References: <595894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595894/commits/efc7140ee8c3fe415237cd1440b6394ec800d4a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201010237.t7MjUms7qFTCAPzaNy-BJ_QfWX7F3i1ckr6U2EXuopM@z>

---
 pkgs/by-name/fo/forgejo-mcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
index 0e128a762cac..94373e5395cc 100644
--- a/pkgs/by-name/fo/forgejo-mcp/package.nix
+++ b/pkgs/by-name/fo/forgejo-mcp/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "forgejo-mcp";
-  version = "3.4.1";
+  version = "3.7.1";
 
   # Plain git fetch: upstream's Forgejo instance has source-archive
   # downloads disabled, so fetchFromForgejo (tarball-based) cannot be used.
   src = fetchgit {
     url = "https://git.b4mad.industries/agentic-forges/forgejo-mcp.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-01u88pwaAyy+wg4YhCeHQqoODNeUonhkRiH1pGDhkK0=";
+    hash = "sha256-DsISCLnDmsyos5/9fny8caCTLJarg56/4wjFc6K3Xuc=";
   };
 
-  vendorHash = "sha256-pz0K4AMoUJjbVjVjOI9mbR1P+8rolehijF1x+3YP6VI=";
+  vendorHash = "sha256-SDIR84nFkyBEBoGej0uuezhU1qXLQcxzYwWj3HA9omE=";
 
   ldflags = [
     "-s"
