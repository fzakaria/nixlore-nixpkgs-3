From: "Maximilian Bode" <maximilian.bode@tngtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flink_1_5: 1.5.0 -> 1.5.3
Date: Fri, 14 Sep 2018 16:36:28 +0000
Message-ID: <46659.patch.c8f602528bd6@nixpkgs.nixlore.dev>
In-Reply-To: <46659@nixpkgs.nixlore.dev>
References: <46659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46659/commits/c8f602528bd6d505163c35abf79a815b0b3e3afb
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/flink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/flink/default.nix b/pkgs/applications/networking/cluster/flink/default.nix
index b23b730a1cab..d9c96da70b14 100644
--- a/pkgs/applications/networking/cluster/flink/default.nix
+++ b/pkgs/applications/networking/cluster/flink/default.nix
@@ -16,9 +16,9 @@ let
       hadoopBundle = "";
     };
     "1.5" = {
-      flinkVersion = "1.5.0";
+      flinkVersion = "1.5.3";
       scalaVersion = "2.11";
-      sha256 = "0n5023dj8ivmbhqxmb3abmfh3ahb9vmcywq5i0ll5p7xxcw2c1cv";
+      sha256 = "1fq7pd5qpchkkwhh30h3l9rhf298jfcfv2dc50z39qmwwijdjajk";
       hadoopBundle = "";
     };
     "1.6" = {
