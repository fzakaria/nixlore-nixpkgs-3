From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] kmodigest: 0.1.0 -> 0.2.0
Date: Sat, 19 Dec 2026 12:59:35 +0000
Message-ID: <604642.patch.a5498f779fb8@nixpkgs.nixlore.dev>
In-Reply-To: <604642@nixpkgs.nixlore.dev>
References: <604642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604642/commits/a5498f779fb8ce4f1d9d91b466cdafd4e15ef48e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219125935.DIQLG-BuMRpOL08HT0aoE9ABwLcjCQQQF-kUrdY3CWU@z>

(cherry picked from commit 8b4cc5b29455d89397c2d805b7125898f48001d6)
---
 pkgs/by-name/km/kmodigest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/km/kmodigest/package.nix b/pkgs/by-name/km/kmodigest/package.nix
index 9b087428ae8d..977a9a49c389 100644
--- a/pkgs/by-name/km/kmodigest/package.nix
+++ b/pkgs/by-name/km/kmodigest/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kmodigest";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "emilazy";
     repo = "boot-security-tools";
     tag = "kmodigest/v${finalAttrs.version}";
-    hash = "sha256-DXgDf6GHEz6N3YWwsBIQOZm7m5OCoJMeK+357zcU5tc=";
+    hash = "sha256-ZyAP7phTDvBiMyHaNLCjrVhu69iybBcc93ShO5IkKv0=";
   };
 
-  cargoHash = "sha256-tTsPubllIqtCoVGk81ZK34NkuqElm6OQjwWp4xdt/Ek=";
+  cargoHash = "sha256-W5Sg86mnoVvvtkT/tHI644GkR+kPATwIRMOi89A+RU8=";
 
   buildAndTestSubdir = "kmodigest";
 
