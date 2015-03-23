From: "Kevin Marsh" <kevinmarsh3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gspread: remove accidental sha256 value
Date: Mon, 23 Mar 2015 13:51:05 +0000
Message-ID: <6948.patch.b04f31f801cb@nixpkgs.nixlore.dev>
In-Reply-To: <6948@nixpkgs.nixlore.dev>
References: <6948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6948/commits/b04f31f801cbdfa39e07a4c7b875d041f2acf60f
X-GitHub-Login: kevinmarsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b4715e8e3667..3cad790b3489 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5146,7 +5146,6 @@ let
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/g/gspread/${name}.tar.gz";
       md5 = "5a71e4e3fc509dc1c4d34722f102dec1";
-      sha256 = "01kihhnzp60694hib6bvqzy1ikbfpmlmbrhsav7xip2jwvwmx96v";
     };
 
     meta = {
