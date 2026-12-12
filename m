From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogup: 1.11.0 -> 1.12.3
Date: Sat, 12 Dec 2026 11:50:19 +0000
Message-ID: <601284.patch.a5210ed27029@nixpkgs.nixlore.dev>
In-Reply-To: <601284@nixpkgs.nixlore.dev>
References: <601284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601284/commits/a5210ed2702911270b1f3d88ece1ae301db11273
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212115019._uEpyFH08a4aJ3b0-Q0bb6v1RWrBhmkRc0gfwUie6DA@z>

---
 pkgs/by-name/go/gogup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gogup/package.nix b/pkgs/by-name/go/gogup/package.nix
index b20046501bd0..889c70a5a75f 100644
--- a/pkgs/by-name/go/gogup/package.nix
+++ b/pkgs/by-name/go/gogup/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gogup";
-  version = "1.11.0";
+  version = "1.12.3";
 
   src = fetchFromGitHub {
     owner = "nao1215";
     repo = "gup";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RiKlUk+VAyX3MtOsQmMxLNzfhK10M3/X+dveBLF+OrM=";
+    hash = "sha256-4KO7l12Dak3tbsMTabowH79sta16Twd6VSOsxO6F2vE=";
   };
 
-  vendorHash = "sha256-Ix+wzomD6udHKJgKXbC9MSBE7mokyWkomWcvZL+6pA0=";
+  vendorHash = "sha256-Acet0oIV8d1/6uOqxCOkF8fBp9Q9LCXLjmkDc5ixiQI=";
   doCheck = false;
 
   ldflags = [
