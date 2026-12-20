From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tremotesf: 2.10.1 -> 2.11.0
Date: Sun, 20 Dec 2026 17:40:30 +0000
Message-ID: <605139.patch.c366929c5650@nixpkgs.nixlore.dev>
In-Reply-To: <605139@nixpkgs.nixlore.dev>
References: <605139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605139/commits/c366929c565075fe683e95087138f3634945a058
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tremotesf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tremotesf/package.nix b/pkgs/by-name/tr/tremotesf/package.nix
index 255283e2f0bc..bfd5af503ede 100644
--- a/pkgs/by-name/tr/tremotesf/package.nix
+++ b/pkgs/by-name/tr/tremotesf/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tremotesf";
-  version = "2.10.1";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "equeim";
     repo = "tremotesf2";
     tag = finalAttrs.version;
-    hash = "sha256-x7OH6aWL9+8s7HdX8HZfwQQA10m5MByD+TPsdkeDSV0=";
+    hash = "sha256-X/QgDG7SjIHXYXwCFJGIp/kts1UnD7G/2kW2YbTN5BQ=";
     # We need this for src/libtremotesf
     fetchSubmodules = true;
   };
