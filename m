From: "Robert Kreuzer" <robert.kreuzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] icepeak: init at 0.7.2
Date: Wed, 18 Mar 2020 12:43:52 +0000
Message-ID: <82849.patch.8aee4f4eeb0d@nixpkgs.nixlore.dev>
In-Reply-To: <82849@nixpkgs.nixlore.dev>
References: <82849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82849/commits/8aee4f4eeb0d9eba68428953bf8a9607e5579e42
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b78ce32b1090..4b1d39324010 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4175,6 +4175,8 @@ in
 
   icecast = callPackage ../servers/icecast { };
 
+  icepeak = haskellPackages.icepeak;
+
   iceshelf = callPackage ../tools/backup/iceshelf { };
 
   darkice = callPackage ../tools/audio/darkice { };
