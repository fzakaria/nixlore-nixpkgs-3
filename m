From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libvpl: 2.16.0 -> 2.18.0
Date: Sun, 27 Dec 2026 20:55:05 +0000
Message-ID: <608212.patch.ac369a55746b@nixpkgs.nixlore.dev>
In-Reply-To: <608212@nixpkgs.nixlore.dev>
References: <608212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608212/commits/ac369a55746bb109cb9a48d2bb37d3c5b6616aa3
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libvpl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libvpl/package.nix b/pkgs/by-name/li/libvpl/package.nix
index 6043bfabde61..6079ef960ba3 100644
--- a/pkgs/by-name/li/libvpl/package.nix
+++ b/pkgs/by-name/li/libvpl/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvpl";
-  version = "2.16.0";
+  version = "2.18.0";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "libvpl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TbneMexrGShBE83WRCHvECucG2/eYMtljwb3yvCTP7k=";
+    hash = "sha256-0e8kwiq+Sc9RZBJ+D1eVm7X9v8k46EuCiyjPvEa2dfQ=";
   };
 
   strictDeps = true;
