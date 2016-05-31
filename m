From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] gitolite: 3.6.3 -> 3.6.5
Date: Tue, 31 May 2016 10:52:55 +0000
Message-ID: <15856.patch.b92e145098ca@nixpkgs.nixlore.dev>
In-Reply-To: <15856@nixpkgs.nixlore.dev>
References: <15856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15856/commits/b92e145098ca286b4af3be8197aec2d5aa676c11
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitolite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gitolite/default.nix b/pkgs/applications/version-management/gitolite/default.nix
index 5e1feacd83d4..77c299a6204c 100644
--- a/pkgs/applications/version-management/gitolite/default.nix
+++ b/pkgs/applications/version-management/gitolite/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "gitolite-${version}";
-  version = "3.6.3";
+  version = "3.6.5";
 
   src = fetchurl {
     url = "https://github.com/sitaramc/gitolite/archive/v${version}.tar.gz";
-    sha256 = "16cxifjxnri719qb6zzwkdf61x5y957acbdhcgqcan23x1mfn84v";
+    sha256 = "0xpqg04gyr4dhdhxx5lbk61lwwd5ml32530bigg2qy663icngwqm";
   };
 
   buildInputs = [ git nettools perl ];
