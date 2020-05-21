From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dfhack: 0.47.04-alpha0 -> 0.47.04-r1
Date: Thu, 21 May 2020 09:25:46 +0000
Message-ID: <88497.patch.a86f8edbcc95@nixpkgs.nixlore.dev>
In-Reply-To: <88497@nixpkgs.nixlore.dev>
References: <88497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88497/commits/a86f8edbcc9591abdbfa278ee120edb8bb52cbc7
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index bd37f6180b14..1ebf55311645 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -53,10 +53,10 @@ let
       prerelease = true;
     };
     "0.47.04" = {
-      dfHackRelease = "0.47.04-alpha0";
-      sha256 = "07056k6717mqim9skwjprqplj8jmmli6g4p2c72c8000jwnn2hjy";
-      xmlRev = "23500e4e9bd1885365d0a2ef1746c321c1dd50aa";
-      prerelease = true;
+      dfHackRelease = "0.47.04-r1";
+      sha256 = "10awv5nlifqrw42hiiz846f4q5x8xbxzj6l4s8qznhi1dbmdnjqm";
+      xmlRev = "2079b9fb69b8b4db48aa35ec54a96f5cca7cc8ef";
+      prerelease = false;
     };
   };
 
