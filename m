From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] journalbeat: set version to 5 because that's the default in 19.03
Date: Fri, 10 May 2019 16:55:46 +0000
Message-ID: <61244.patch.d4ecde0914f6@nixpkgs.nixlore.dev>
In-Reply-To: <61244@nixpkgs.nixlore.dev>
References: <61244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61244/commits/d4ecde0914f649f716ae8bcd96db927eba479277
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b443784f943a..5a4d7d61e50c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -964,7 +964,7 @@ in
   heartbeat = heartbeat6;
   metricbeat = metricbeat6;
   packetbeat = packetbeat6;
-  journalbeat = journalbeat6;
+  journalbeat = journalbeat5;
 
   bfr = callPackage ../tools/misc/bfr { };
 
