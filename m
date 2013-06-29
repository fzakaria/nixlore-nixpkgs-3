From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-demjson: add missing license (LGPLv3 or later)
Date: Sat, 29 Jun 2013 18:35:02 +0000
Message-ID: <691.patch.ae1c5a58440b@nixpkgs.nixlore.dev>
In-Reply-To: <691@nixpkgs.nixlore.dev>
References: <691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/691/commits/ae1c5a58440baecfbf3157ba13e9a49322fcbf9d
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00bcfcfd33cf..8993e467632a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1015,6 +1015,7 @@ pythonPackages = python.modules // rec {
     meta = {
       description = "Encoder/decoder and lint/validator for JSON (JavaScript Object Notation)";
       homepage = http://deron.meranda.us/python/demjson/;
+      license = stdenv.lib.licenses.lgpl3Plus;
       maintainers = with stdenv.lib.maintainers; [ bjornfor ];
       platforms = stdenv.lib.platforms.all;
     };
