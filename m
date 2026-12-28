From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.autopair: 2.0.0 -> 2.1.0
Date: Mon, 28 Dec 2026 04:00:35 +0000
Message-ID: <608341.patch.46a79857853e@nixpkgs.nixlore.dev>
In-Reply-To: <608341@nixpkgs.nixlore.dev>
References: <608341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608341/commits/46a79857853eec9e8a9077dbad01d9c2076c5a87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228040035.4B_I1WrpOwQeRmMXSyTCn_BnfIjkfczIP4xPPn36yP0@z>

---
 pkgs/shells/fish/plugins/autopair.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/autopair.nix b/pkgs/shells/fish/plugins/autopair.nix
index 0c3df4708281..34a17410e7b3 100644
--- a/pkgs/shells/fish/plugins/autopair.nix
+++ b/pkgs/shells/fish/plugins/autopair.nix
@@ -5,13 +5,13 @@
 }:
 buildFishPlugin (finalAttrs: {
   pname = "autopair";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = "autopair.fish";
     tag = finalAttrs.version;
-    hash = "sha256-PDqXQXv2OyUSgYeBKs9Z2ecDHVhd+wUF+AE85G02q18=";
+    hash = "sha256-0AfTMlmwwkPzI6uOAhfrdo5tW1Ff3ClT5riZiFy3T6E=";
   };
 
   meta = {
