From: "Sebastian Walz" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/nano: fixed typo
Date: Thu, 07 May 2020 14:04:19 +0000
Message-ID: <87192.patch.3ea312f66f6f@nixpkgs.nixlore.dev>
In-Reply-To: <87192@nixpkgs.nixlore.dev>
References: <87192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87192/commits/3ea312f66f6f2ae019f99adf74b0b87ee904ca43
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

›the nixos-rebuid‹ → ›nixos-rebuild‹
---
 nixos/modules/programs/nano.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
index 7c621bf606a2..5eb172dc0c23 100644
--- a/nixos/modules/programs/nano.nix
+++ b/nixos/modules/programs/nano.nix
@@ -877,7 +877,7 @@ in
   config = lib.mkIf cfg.enable {
     environment.etc.nanorc.text = lib.concatStringsSep "\n" (
       [
-        "# This File was generated and will be overridden by the nixos-rebuid."
+        "# This File was generated and will be overridden by nixos-rebuild."
         ""
         "# == OPTIONS =="
       ]                                                                                                                     ++
