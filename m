From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-swift: 1.43.0 -> 1.44.0
Date: Tue, 22 Dec 2026 06:58:53 +0000
Message-ID: <605877.patch.f6b5fd80233b@nixpkgs.nixlore.dev>
In-Reply-To: <605877@nixpkgs.nixlore.dev>
References: <605877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605877/commits/f6b5fd80233be1e9c0c417cc7c965259799643bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-swift/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-swift/package.nix b/pkgs/by-name/pr/protoc-gen-swift/package.nix
index 85e295e73662..4a22591b3222 100644
--- a/pkgs/by-name/pr/protoc-gen-swift/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-swift/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "protoc-gen-swift";
-  version = "1.43.0";
+  version = "1.44.0";
 
   src = fetchFromGitHub {
     owner = "apple";
     repo = "swift-protobuf";
     rev = "${finalAttrs.version}";
-    hash = "sha256-IsSYcY+JrfdY1wyQ24Qqvsu6N1JgJKkeeVAvmSix0tk=";
+    hash = "sha256-gaZM+oMQVpgZarWy4iZXlXTxxKHIGTobW1D5A533SRI=";
     fetchSubmodules = true;
   };
 
