From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coroot-node-agent: 1.38.3 -> 1.38.6
Date: Tue, 15 Dec 2026 18:12:02 +0000
Message-ID: <602891.patch.9ad1f90cd406@nixpkgs.nixlore.dev>
In-Reply-To: <602891@nixpkgs.nixlore.dev>
References: <602891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602891/commits/9ad1f90cd406e8232dcc9278d8fddbce497d5d71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215181202.j73J5sleemXnI_Hib9aGbpHWSgKxdFEcypddthEk-70@z>

---
 pkgs/by-name/co/coroot-node-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coroot-node-agent/package.nix b/pkgs/by-name/co/coroot-node-agent/package.nix
index 4392e6bae07c..f0b76493c6b0 100644
--- a/pkgs/by-name/co/coroot-node-agent/package.nix
+++ b/pkgs/by-name/co/coroot-node-agent/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "coroot-node-agent";
-  version = "1.38.3";
+  version = "1.38.6";
 
   src = fetchFromGitHub {
     owner = "coroot";
     repo = "coroot-node-agent";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-whN5u2i1NWkMwhfys1s/KaDkDR5zANUJE/5+7Whr/JA=";
+    hash = "sha256-cWwc9S+24AiUZHNG7ud+b+tsGkzMUpkcRdVxyBS3XA8=";
   };
 
-  vendorHash = "sha256-F5vu40g4KCmFIsU0zA6/4bBtTKtZ5oXWwQjTtoD62K0=";
+  vendorHash = "sha256-0/ZCE+EWiIElFl4wOlSuTVmhCMRwyvdEuVzbkQOoq8E=";
 
   buildInputs = [ systemdLibs ];
 
