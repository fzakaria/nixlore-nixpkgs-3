From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/hylafax: add 'yarny' (= myself) as maintainer
Date: Sat, 06 Apr 2019 17:30:23 +0000
Message-ID: <59081.patch.1438f7b66494@nixpkgs.nixlore.dev>
In-Reply-To: <59081@nixpkgs.nixlore.dev>
References: <59081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59081/commits/1438f7b66494e02588fc48759348099317353e6f
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to do this when I submitted this module with
commit 12fa95f2d696b6babb365a27efef140e7113cc34.
---
 nixos/modules/services/networking/hylafax/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/hylafax/default.nix b/nixos/modules/services/networking/hylafax/default.nix
index 4c63b822d165..d8ffa3fc04d2 100644
--- a/nixos/modules/services/networking/hylafax/default.nix
+++ b/nixos/modules/services/networking/hylafax/default.nix
@@ -26,4 +26,6 @@
     }];
   };
 
+  meta.maintainers = [ lib.maintainers.yarny ];
+
 }
