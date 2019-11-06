From: "Marius Bergmann" <marius@mtbit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] terraform-provider-pass: init at 1.2.1
Date: Wed, 06 Nov 2019 21:25:48 +0000
Message-ID: <72939.patch.bc0a2adb2229@nixpkgs.nixlore.dev>
In-Reply-To: <72939@nixpkgs.nixlore.dev>
References: <72939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72939/commits/bc0a2adb22299f737e2e8c6fba7b6d4acded109e
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/data.nix       | 8 ++++++++
 .../networking/cluster/terraform-providers/providers.txt  | 1 +
 2 files changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/data.nix b/pkgs/applications/networking/cluster/terraform-providers/data.nix
index b561637c1edd..6be9a5092baa 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/data.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/data.nix
@@ -792,6 +792,14 @@
       version = "0.2.0";
       sha256  = "0ic5b9djhnb1bs2bz3zdprgy3r55dng09xgc4d9l9fyp85g2amaz";
     };
+  pass =
+    {
+      owner   = "camptocamp";
+      repo    = "terraform-provider-pass";
+      rev     = "1.2.1";
+      version = "1.2.1";
+      sha256  = "1hf5mvgz5ycp7shiy8px205d9kwswfjmclg7mlh9a55bkraffahk";
+    };
   matchbox =
     {
       owner   = "poseidon";
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.txt b/pkgs/applications/networking/cluster/terraform-providers/providers.txt
index 716f60508a92..bdde66006787 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.txt
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.txt
@@ -11,6 +11,7 @@ terraform-providers terraform-provider- terraform-provider-\\(azure-classic\\|sc
 
 # include providers from individual repos
 ajbosco/terraform-provider-segment
+camptocamp/terraform-provider-pass
 poseidon/terraform-provider-matchbox
 spaceapegames/terraform-provider-wavefront
 tweag/terraform-provider-nixos
