From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] all-packages: Fix mergo.
Date: Wed, 28 Jun 2017 07:17:13 +0000
Message-ID: <26923.patch.3b082e9af91c@nixpkgs.nixlore.dev>
In-Reply-To: <26923@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923/commits/3b082e9af91cecd85cbe75f02264ffc93b680456
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3dd5654eff50..c861ab019f0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11354,8 +11354,6 @@ in
 
   captive-browser = callPackage ../applications/networking/browsers/captive-browser { };
 
-  ccnx = callPackage ../development/libraries/ccnx { };
-
   # Named data networking (NDN) libraries and tooling.
   ndn-cxx = callPackage ../development/libraries/ndn-cxx { };
   nfd = callPackage ../servers/named-data/nfd { };
