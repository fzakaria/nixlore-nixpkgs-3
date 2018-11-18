From: "Maximilian Bode" <maximilian.bode@tngtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flink_1_5: 1.5.4 -> 1.5.5
Date: Sun, 18 Nov 2018 14:30:09 +0000
Message-ID: <50592.patch.3124d0925e48@nixpkgs.nixlore.dev>
In-Reply-To: <50592@nixpkgs.nixlore.dev>
References: <50592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50592/commits/3124d0925e488d1f86c3c2757565cc3da4130d8f
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/flink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/flink/default.nix b/pkgs/applications/networking/cluster/flink/default.nix
index e7c779301155..e5f437a89ad9 100644
--- a/pkgs/applications/networking/cluster/flink/default.nix
+++ b/pkgs/applications/networking/cluster/flink/default.nix
@@ -4,8 +4,8 @@
 let
   versionMap = {
     "1.5" = {
-      flinkVersion = "1.5.4";
-      sha256 = "193cgiykzbsm6ygnr1h45504xp2qxjikq188wkgivdj9a4wa04il";
+      flinkVersion = "1.5.5";
+      sha256 = "18wqcqi3gyqd40nspih99gq7ylfs20b35f4dcrspffagwkfp2l4z";
     };
     "1.6" = {
       flinkVersion = "1.6.2";
