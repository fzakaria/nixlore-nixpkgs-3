From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dhparams module: add self as maintainer
Date: Tue, 30 Oct 2018 16:09:01 +0000
Message-ID: <49469.patch.888034f6cac0@nixpkgs.nixlore.dev>
In-Reply-To: <49469@nixpkgs.nixlore.dev>
References: <49469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49469/commits/888034f6cac0e63ca72ef495ce9a77fb33939ae9
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/dhparams.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
index e2b84c3e3b38..62a499ea624d 100644
--- a/nixos/modules/security/dhparams.nix
+++ b/nixos/modules/security/dhparams.nix
@@ -170,4 +170,6 @@ in {
       '';
     }) cfg.params;
   };
+
+  meta.maintainers = with lib.maintainers; [ ekleog ];
 }
