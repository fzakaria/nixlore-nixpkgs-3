From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/hylafax: add 'yarny' (= myself) as maintainer
Date: Fri, 19 Apr 2019 15:19:06 +0000
Message-ID: <59894.patch.803d10f6240a@nixpkgs.nixlore.dev>
In-Reply-To: <59894@nixpkgs.nixlore.dev>
References: <59894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59894/commits/803d10f6240a25b9d1f08f09de6bb932931b917e
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to do this when I submitted this module with
commit 12fa95f2d696b6babb365a27efef140e7113cc34.

(cherry picked from commit 1438f7b66494e02588fc48759348099317353e6f)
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
