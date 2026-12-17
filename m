From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfpm: 2.49.1 -> 2.49.2
Date: Thu, 17 Dec 2026 10:28:36 +0000
Message-ID: <603630.patch.efce79600e00@nixpkgs.nixlore.dev>
In-Reply-To: <603630@nixpkgs.nixlore.dev>
References: <603630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603630/commits/efce79600e006730819cf5341efda8866cfd4d44
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/goreleaser/nfpm/compare/v2.49.1...v2.49.2

Changelog: https://github.com/goreleaser/nfpm/releases/tag/v2.49.2
---
 pkgs/by-name/nf/nfpm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nf/nfpm/package.nix b/pkgs/by-name/nf/nfpm/package.nix
index c50432cca235..d6b5d118dfe1 100644
--- a/pkgs/by-name/nf/nfpm/package.nix
+++ b/pkgs/by-name/nf/nfpm/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nfpm";
-  version = "2.49.1";
+  version = "2.49.2";
 
   src = fetchFromGitHub {
     owner = "goreleaser";
     repo = "nfpm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hbziinobX8usa6Rfzrf7tm/3qDj6PtUhife/C2/9zCM=";
+    hash = "sha256-ORRg2adMzLwM+MDu9B25x+dbJNlgo69Ecw+peB8mwWk=";
   };
 
-  vendorHash = "sha256-Ov5Jb2O3IhOFhvADXqZ8Cq+HZ2KBH4dRvUwlQFNbQ5k=";
+  vendorHash = "sha256-Joyrjhg+sldQTl2TkTn5gxaHB8D5pkYnaK9NE5N3pT0=";
 
   ldflags = [
     "-s"
