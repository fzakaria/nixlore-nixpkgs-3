From: "Jos van Bakel" <josvanbakel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python: 2018.9.1 -> 2018.9.2
Date: Thu, 08 Nov 2018 10:06:33 +0000
Message-ID: <49898.patch.38efdfe94920@nixpkgs.nixlore.dev>
In-Reply-To: <49898@nixpkgs.nixlore.dev>
References: <49898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49898/commits/38efdfe949204c922c2b8ec2aa8fe955980b7c5c
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
index a2d04edea19f..6b6d0d6ce59b 100644
--- a/pkgs/misc/vscode-extensions/python/default.nix
+++ b/pkgs/misc/vscode-extensions/python/default.nix
@@ -20,8 +20,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "python";
     publisher = "ms-python";
-    version = "2018.9.1";
-    sha256 = "050r1rb0xyfikfa6iq741s368xz600pqdk74w6cxszxpy8kl2hng";
+    version = "2018.9.2";
+    sha256 = "11fg6dfs3f7yhzw393hi7gd7p1bvz9bnxnchmi4w2a5drj4hcs1n";
   };
 
   postPatch = ''
