From: "David Tulig" <david.tulig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyelasticsearch: add comment that tests require an elasticsearch instance
Date: Thu, 29 Oct 2015 19:05:48 +0000
Message-ID: <10701.patch.56cab134a316@nixpkgs.nixlore.dev>
In-Reply-To: <10701@nixpkgs.nixlore.dev>
References: <10701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10701/commits/56cab134a316285fe582099954f0555c596322be
X-GitHub-Login: dtulig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6be0ddd6c7a6..36be21237987 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13170,6 +13170,7 @@ let
       sha256 = "18wp6llfjv6hvyhr3f6i8dm9wc5rf46wiqsfxwpvnf6mdrvk6xr7";
     };
 
+    # Tests require a local instance of elasticsearch
     doCheck = false;
 
     meta = {
