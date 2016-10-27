From: "Gregor Kleen" <pngwjpgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Fix syntax
Date: Thu, 27 Oct 2016 17:58:35 +0000
Message-ID: <19933.patch.f62d04815bb2@nixpkgs.nixlore.dev>
In-Reply-To: <19933@nixpkgs.nixlore.dev>
References: <19933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19933/commits/f62d04815bb24ee4a4876c372c9ccd970491464e
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postsrsd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
index 4b529d8d1240..6dac8421fbf4 100644
--- a/nixos/modules/services/mail/postsrsd.nix
+++ b/nixos/modules/services/mail/postsrsd.nix
@@ -32,7 +32,7 @@ in {
       };
 
       separator = mkOption {
-        type = types.enum ["-", "=", "+"];
+        type = types.enum ["-" "=" "+"];
         default = "=";
         description = "First separator character in generated addresses";
       };
