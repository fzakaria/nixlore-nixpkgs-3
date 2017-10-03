From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove whitespace
Date: Tue, 03 Oct 2017 22:07:45 +0000
Message-ID: <30068.patch.c8763ddc8720@nixpkgs.nixlore.dev>
In-Reply-To: <30068@nixpkgs.nixlore.dev>
References: <30068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30068/commits/c8763ddc8720251c458276ad14e5bb3b4a628a0a
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/osm2xmap/default.nix | 4 ----
 pkgs/top-level/all-packages.nix             | 2 +-
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/osm2xmap/default.nix b/pkgs/applications/misc/osm2xmap/default.nix
index 60401c412fc8..5787adef2a3e 100644
--- a/pkgs/applications/misc/osm2xmap/default.nix
+++ b/pkgs/applications/misc/osm2xmap/default.nix
@@ -31,8 +31,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.mpickering ];
     platforms = with stdenv.lib.platforms; linux;
   };
-
-
 }
-
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0eb4d73bcb08..4f7fdba0f8dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10106,7 +10106,7 @@ with pkgs;
       url = "https://github.com/jbeder/yaml-cpp/archive/release-0.3.0.tar.gz";
       sha256 = "12aszqw6svwlnb6nzhsbqhz3c7vnd5ahd0k6xlj05w8lm83hx3db";
       };
-    });
+  });
 
   # interception-tools needs this. This should be removed when there is a new
   # release of libyamlcpp, i.e. when the version of libyamlcpp is newer than
