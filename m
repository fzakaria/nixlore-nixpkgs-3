From: "Kirill Strukov" <stkirik@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix sha
Date: Mon, 07 Oct 2019 11:45:23 +0000
Message-ID: <70615.patch.2742abcf4287@nixpkgs.nixlore.dev>
In-Reply-To: <70615@nixpkgs.nixlore.dev>
References: <70615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70615/commits/2742abcf4287a326829fef6a01b9ca15b4a252cf
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/act/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/act/default.nix b/pkgs/tools/admin/act/default.nix
index 8416f0609ece..faeb8a71d4b5 100644
--- a/pkgs/tools/admin/act/default.nix
+++ b/pkgs/tools/admin/act/default.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
     sha256 = "1y1bvk93dzsxwjakmgpb5qyy3lqng7cdabi64b555c1z6b42mf58";
   };
 
-  modSha256 = "0g7j9ysvsh7k8sg5nkxmkqnsa0xl824hynfg6cbmdydmb4lvv9rq";
+  modSha256 = "1c8bx9jb14f70aihnjbzk1js110s9r4nkdfps27kphn65bw2pxn0";
 
   subPackages = [ "." ];
 
