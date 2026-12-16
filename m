From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.bgutil-ytdlp-pot-provider: remove inexistent npmDepsFetcherVersion
Date: Wed, 16 Dec 2026 22:09:33 +0000
Message-ID: <603427.patch.5534127ef2dc@nixpkgs.nixlore.dev>
In-Reply-To: <603427@nixpkgs.nixlore.dev>
References: <603427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603427/commits/5534127ef2dcc8818150ce517dc7883f01c2837d
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bgutil-ytdlp-pot-provider/default.nix         | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
index fb56197e0ac1..9fd2d42eac9c 100644
--- a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
+++ b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
@@ -33,7 +33,6 @@ buildPythonPackage rec {
   npmDeps = fetchNpmDeps {
     name = "${pname}-${version}-npm-deps";
     src = src + "/server";
-    npmDepsFetcherVersion = 3;
     hash = "sha256-Ffse1RelOmLpfYM50zZ/xqkfy9l2TGYE8CumK0b9cQg=";
   };
 
