From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autotrace: 0.31.11 -> 0.40.1
Date: Thu, 26 Nov 2026 05:02:19 +0000
Message-ID: <593440.patch.a97143228c4e@nixpkgs.nixlore.dev>
In-Reply-To: <593440@nixpkgs.nixlore.dev>
References: <593440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593440/commits/a97143228c4e2b044c34e298d560af7ba825358f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autotrace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autotrace/package.nix b/pkgs/by-name/au/autotrace/package.nix
index 29d5c9c33ebf..91f5d4254c38 100644
--- a/pkgs/by-name/au/autotrace/package.nix
+++ b/pkgs/by-name/au/autotrace/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "autotrace";
-  version = "0.31.11";
+  version = "0.40.1";
 
   src = fetchFromGitHub {
     owner = "autotrace";
     repo = "autotrace";
     tag = version;
-    hash = "sha256-M4a+/RbuAfH7i7Dbo8YA0I34VhChSu6UbM3a0aUj5qw=";
+    hash = "sha256-PVqSacal6CmI4kRND1ij+kWywGivSURO7CoyMQwKjuQ=";
   };
 
   nativeBuildInputs = [
