From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxer-canary-bin: 2026.1205.230414 -> 2026.1213.22758
Date: Wed, 16 Dec 2026 18:27:56 +0000
Message-ID: <603328.patch.00eea32f6ab4@nixpkgs.nixlore.dev>
In-Reply-To: <603328@nixpkgs.nixlore.dev>
References: <603328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603328/commits/00eea32f6ab4acbba2609c1d7c9fc78cb5cbaf1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxer-canary-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluxer-canary-bin/package.nix b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
index 0d469d8b244a..406d8e03d24a 100644
--- a/pkgs/by-name/fl/fluxer-canary-bin/package.nix
+++ b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
@@ -8,16 +8,16 @@
 
 let
   pname = "fluxer-canary-bin";
-  version = "2026.1205.230414";
+  version = "2026.1213.22758";
 
   sources = {
     x86_64-linux = {
       arch = "x64";
-      hash = "sha256-9MHzj5hVDQ3D4hxsSEKdX5y7BoinK/F0rMkJc6WWiQM=";
+      hash = "sha256-jQOKMCzGd1VMX5kddNbz0m8zTL7AdVEkQj+5+4yIAgU=";
     };
     aarch64-linux = {
       arch = "arm64";
-      hash = "sha256-b9+YwqvajxZL95rIObjrJ20q/r6MUBRMqcfI5iuzwyQ=";
+      hash = "sha256-f9vPKcp/1se6Tur1CiDYcm1eB4LlNadYAhekznxt1BU=";
     };
   };
 
