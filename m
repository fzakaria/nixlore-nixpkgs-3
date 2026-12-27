From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minutor: 26.3 -> 26.4
Date: Sun, 27 Dec 2026 22:34:25 +0000
Message-ID: <608252.patch.7f7488a37760@nixpkgs.nixlore.dev>
In-Reply-To: <608252@nixpkgs.nixlore.dev>
References: <608252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608252/commits/7f7488a3776092042c25197fd7c6e8781a3d1794
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minutor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minutor/package.nix b/pkgs/by-name/mi/minutor/package.nix
index a02db650dc43..bdf6fc8caa12 100644
--- a/pkgs/by-name/mi/minutor/package.nix
+++ b/pkgs/by-name/mi/minutor/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "minutor";
-  version = "26.3";
+  version = "26.4";
 
   src = fetchFromGitHub {
     owner = "mrkite";
     repo = "minutor";
     tag = finalAttrs.version;
-    sha256 = "sha256-w6BsNPtXyyyKi+VdjBm6fD2Dz10lq9QrMbtENkbE3f0=";
+    sha256 = "sha256-8ZTzy0ffdmqK7d0Iq60LL8HVskSub1amHTwEWpC5MyE=";
   };
 
   preConfigure = ''
