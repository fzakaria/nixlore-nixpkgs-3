From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] libslirp: 4.9.8 -> 4.9.9
Date: Wed, 23 Dec 2026 11:31:33 +0000
Message-ID: <606368.patch.5413b277f1fe@nixpkgs.nixlore.dev>
In-Reply-To: <606368@nixpkgs.nixlore.dev>
References: <606368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606368/commits/5413b277f1febe21eb4447f4ff8529e14920c933
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223113133.o2_UjBnbWI5_6dZ6JAhXDOjDqInrqE1TZDLtKaor6ns@z>

(cherry picked from commit 86ccd296aec23fced450a56b9f077f448bb6d455)
---
 pkgs/by-name/li/libslirp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libslirp/package.nix b/pkgs/by-name/li/libslirp/package.nix
index e5224e1a8d39..9076fc0bd068 100644
--- a/pkgs/by-name/li/libslirp/package.nix
+++ b/pkgs/by-name/li/libslirp/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libslirp";
-  version = "4.9.8";
+  version = "4.9.9";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "slirp";
     repo = "libslirp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NfJyZlPSj0F8RxGNp/yDRXgAiHG1M7PYMKYQ7dmL18I=";
+    hash = "sha256-Ti0uc9rtdnd6j1ae8AXEKNf0R1WcHWfcH3TFPou3Z9k=";
   };
 
   __structuredAttrs = true;
