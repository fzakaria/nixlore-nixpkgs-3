From: "Vanessa McHale" <tmchale@wisc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] init tweet-hs at 0.5.3.2
Date: Sat, 08 Apr 2017 05:18:28 +0000
Message-ID: <24736.patch.47e943e8d1a5@nixpkgs.nixlore.dev>
In-Reply-To: <24736@nixpkgs.nixlore.dev>
References: <24736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24736/commits/47e943e8d1a5a5072ee9dd9071d889119ee7ff8b
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8335e54a02e9..7fa8bd83cc4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4428,6 +4428,8 @@ with pkgs;
 
   time = callPackage ../tools/misc/time { };
 
+  tweet-hs = haskell.lib.justStaticExecutables haskellPackages.tweet-hs;
+
   qfsm = callPackage ../applications/science/electronics/qfsm { };
 
   tkgate = callPackage ../applications/science/electronics/tkgate/1.x.nix { };
