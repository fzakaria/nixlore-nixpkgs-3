From: =?utf-8?q?Gabriel_F=C3=A9ron?= <feron.gabriel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in customisation.nix
Date: Mon, 02 Sep 2019 11:40:23 +0000
Message-ID: <67940.patch.4b5afe54dea9@nixpkgs.nixlore.dev>
In-Reply-To: <67940@nixpkgs.nixlore.dev>
References: <67940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67940/commits/4b5afe54dea9d76735ea5d591f60a2b46553a04b
X-GitHub-Login: gferon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 1f5eb0d11e8b..3be36fcd719b 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -47,7 +47,7 @@ rec {
 
 
   /* `makeOverridable` takes a function from attribute set to attribute set and
-     injects `override` attibute which can be used to override arguments of
+     injects `override` attribute which can be used to override arguments of
      the function.
 
        nix-repl> x = {a, b}: { result = a + b; }
