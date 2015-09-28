From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] calibre-server service: add type to libraryDir option
Date: Mon, 28 Sep 2015 03:33:10 +0000
Message-ID: <10107.patch.922bf3986b10@nixpkgs.nixlore.dev>
In-Reply-To: <10107@nixpkgs.nixlore.dev>
References: <10107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10107/commits/922bf3986b108b91908bf2d82389cdeae59332ca
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/calibre-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
index b8648770ff4d..a920aa22ccdf 100644
--- a/nixos/modules/services/misc/calibre-server.nix
+++ b/nixos/modules/services/misc/calibre-server.nix
@@ -22,6 +22,7 @@ in
         description = ''
           The directory where the Calibre library to serve is.
           '';
+          type = types.path;
       };
 
     };
