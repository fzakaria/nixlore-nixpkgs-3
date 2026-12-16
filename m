From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.autopair: 1.0.4 -> 2.0.0
Date: Wed, 16 Dec 2026 04:46:36 +0000
Message-ID: <603054.patch.331852a2d6d9@nixpkgs.nixlore.dev>
In-Reply-To: <603054@nixpkgs.nixlore.dev>
References: <603054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603054/commits/331852a2d6d92c32effbcf689d7d23e466f5a408
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/autopair.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/autopair.nix b/pkgs/shells/fish/plugins/autopair.nix
index 486f4903bf67..0c3df4708281 100644
--- a/pkgs/shells/fish/plugins/autopair.nix
+++ b/pkgs/shells/fish/plugins/autopair.nix
@@ -5,13 +5,13 @@
 }:
 buildFishPlugin (finalAttrs: {
   pname = "autopair";
-  version = "1.0.4";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = "autopair.fish";
     tag = finalAttrs.version;
-    hash = "sha256-s1o188TlwpUQEN3X5MxUlD/2CFCpEkWu83U9O+wg3VU=";
+    hash = "sha256-PDqXQXv2OyUSgYeBKs9Z2ecDHVhd+wUF+AE85G02q18=";
   };
 
   meta = {
