From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-mockery: 3.9.2 -> 3.10.0
Date: Wed, 30 Dec 2026 07:36:23 +0000
Message-ID: <609324.patch.11f6415a8911@nixpkgs.nixlore.dev>
In-Reply-To: <609324@nixpkgs.nixlore.dev>
References: <609324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609324/commits/11f6415a89113d83351c08c4b1141abbb3beb62f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-mockery/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
index 7cde4d3bcedc..6f347fed2874 100644
--- a/pkgs/by-name/go/go-mockery/package.nix
+++ b/pkgs/by-name/go/go-mockery/package.nix
@@ -12,13 +12,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "go-mockery";
-  version = "3.9.2";
+  version = "3.10.0";
 
   src = fetchFromGitHub {
     owner = "vektra";
     repo = "mockery";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8DZFCcu19KQRUTeq2RWafZjj6ObJd56lmajl+o6jpEo=";
+    hash = "sha256-IiE4lCakUjuMqKD7z6gRjRpXChE4yz8/9f3PycxbjHA=";
   };
 
   proxyVendor = true;
