From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anker-powerconf-c200-linux-tools: 0.1.0 -> 0.2.0
Date: Fri, 01 Jan 2027 20:33:15 +0000
Message-ID: <610272.patch.113ec96fa5e4@nixpkgs.nixlore.dev>
In-Reply-To: <610272@nixpkgs.nixlore.dev>
References: <610272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610272/commits/113ec96fa5e4932f43144f99ac9f48f33dae8c30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anker-powerconf-c200-linux-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anker-powerconf-c200-linux-tools/package.nix b/pkgs/by-name/an/anker-powerconf-c200-linux-tools/package.nix
index 1d4842c4eaa8..eeb6fd91c841 100644
--- a/pkgs/by-name/an/anker-powerconf-c200-linux-tools/package.nix
+++ b/pkgs/by-name/an/anker-powerconf-c200-linux-tools/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "anker-powerconf-c200-linux-tools";
-  version = "0.1.0";
+  version = "0.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "erans";
     repo = "anker-powerconf-c200-linux-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-txIVTbqxnFQ8GcJgxTp89Qc3U5CXkYolXCO4E1PXHHA=";
+    hash = "sha256-UgnywDKxgWq93CkYZ/ViRktCNrBYMOvI8hIt8Kb2NvU=";
   };
 
   strictDeps = true;
