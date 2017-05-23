From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python.feedgenerator: 1.7 -> 1.9
Date: Tue, 23 May 2017 19:44:03 +0000
Message-ID: <26030.patch.9ede2d15aa8d@nixpkgs.nixlore.dev>
In-Reply-To: <26030@nixpkgs.nixlore.dev>
References: <26030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26030/commits/9ede2d15aa8dea029a59d9e8816524d6604eda11
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f40f60c6294b..de67d029fb65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10799,11 +10799,11 @@ in {
   };
 
   feedgenerator = buildPythonPackage (rec {
-    name = "feedgenerator-1.7";
+    name = "feedgenerator-1.9";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/f/feedgenerator/${name}.tar.gz";
-      sha256 = "5d6b0b10134ac392be0c0c3a39c0e1d7e9c17cc7894590f75981e3f497a4a60f";
+      sha256 = "01mirwkm7xfx539hmvj7g9da1j51gw5lsx74dr0glizskjm5vq2s";
     };
 
     buildInputs = [ pkgs.glibcLocales ];
