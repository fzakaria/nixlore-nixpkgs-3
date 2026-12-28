From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxer-canary-bin: 2026.1213.22758 -> 2026.1228.173701
Date: Mon, 28 Dec 2026 19:53:39 +0000
Message-ID: <608633.patch.1f570f5c48a9@nixpkgs.nixlore.dev>
In-Reply-To: <608633@nixpkgs.nixlore.dev>
References: <608633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608633/commits/1f570f5c48a9c058a29e9eda239799215d36494b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxer-canary-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluxer-canary-bin/package.nix b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
index 406d8e03d24a..a62b56fa16ec 100644
--- a/pkgs/by-name/fl/fluxer-canary-bin/package.nix
+++ b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
@@ -8,16 +8,16 @@
 
 let
   pname = "fluxer-canary-bin";
-  version = "2026.1213.22758";
+  version = "2026.1228.173701";
 
   sources = {
     x86_64-linux = {
       arch = "x64";
-      hash = "sha256-jQOKMCzGd1VMX5kddNbz0m8zTL7AdVEkQj+5+4yIAgU=";
+      hash = "sha256-Sh46Zhy8/mpv63GbShVhtM373WrwwH9XcuIDzR6p9MM=";
     };
     aarch64-linux = {
       arch = "arm64";
-      hash = "sha256-f9vPKcp/1se6Tur1CiDYcm1eB4LlNadYAhekznxt1BU=";
+      hash = "sha256-1hwzDJwPKVGtKMbJwUzY6+oslCVEVv9/a3yYC+cUX4g=";
     };
   };
 
