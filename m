From: "Wei-Ming Yang" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update ostinato.nix
Date: Fri, 01 Jan 2016 06:00:18 +0000
Message-ID: <12055.patch.c754cbebec8e@nixpkgs.nixlore.dev>
In-Reply-To: <12055@nixpkgs.nixlore.dev>
References: <12055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12055/commits/c754cbebec8eac9607766668d508cc8a540a4220
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ostinato: remove some redundant white spaces
---
 nixos/modules/services/networking/ostinato.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ostinato.nix b/nixos/modules/services/networking/ostinato.nix
index 47ee2dc30a99..0d1d598d432a 100644
--- a/nixos/modules/services/networking/ostinato.nix
+++ b/nixos/modules/services/networking/ostinato.nix
@@ -47,7 +47,7 @@ in
           sacrifice the accuracy to reduce the CPU load.
         '';
       };
-      
+  
       rpcServer = {
         address = mkOption {
           type = types.string;
