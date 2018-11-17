From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-run-native: Add gtk3
Date: Sat, 17 Nov 2018 15:39:33 +0000
Message-ID: <50508.patch.523f2ecbc4fe@nixpkgs.nixlore.dev>
In-Reply-To: <50508@nixpkgs.nixlore.dev>
References: <50508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50508/commits/523f2ecbc4fe571e7d8114ecb1ac4d0918ed5941
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 2762155d63ce..567d03bde64e 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -129,6 +129,7 @@ in buildFHSUserEnv rec {
     wayland
     mesa_noglu
     libxkbcommon
+    gtk3
 
     # Other things from runtime
     flac
