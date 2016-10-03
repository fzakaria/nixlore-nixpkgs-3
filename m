From: "Alexandre Peyroux" <alex@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jsbeautifier: add maintainer
Date: Mon, 03 Oct 2016 18:24:22 +0000
Message-ID: <19206.patch.3298c13d5240@nixpkgs.nixlore.dev>
In-Reply-To: <19206@nixpkgs.nixlore.dev>
References: <19206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19206/commits/3298c13d524087d77452702f53e6d384f3c3323d
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdc3c479e4fb..84cdf0bc047e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7406,6 +7406,7 @@ in modules // {
       homepage    = "http://jsbeautifier.org";
       description = "JavaScript unobfuscator and beautifier.";
       license     = stdenv.lib.licenses.mit;
+      maintainers = with maintainers; [ apeyroux ];
     };
   };
 
