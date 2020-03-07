From: "ymeister" <47071325+ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update all-packages.nix
Date: Sat, 07 Mar 2020 16:22:34 +0000
Message-ID: <81989.patch.99cc68436ebf@nixpkgs.nixlore.dev>
In-Reply-To: <81989@nixpkgs.nixlore.dev>
References: <81989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81989/commits/99cc68436ebf482cdc0e4cf0fd3f4ef0d14f4ed0
X-GitHub-Login: ymeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a00adec661d1..2a092f514aa9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -509,6 +509,8 @@ in
   abcm2ps = callPackage ../tools/audio/abcm2ps { };
 
   abcmidi = callPackage ../tools/audio/abcmidi { };
+  
+  alsaequal = callPackage ../tools/audio/alsaequal { };
 
   abduco = callPackage ../tools/misc/abduco { };
 
