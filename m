From: "Stephen G" <stephen@egroat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] terraform-providers.sumologic: init at 0.1.0
Date: Fri, 09 Nov 2018 18:13:48 +0000
Message-ID: <50047.patch.0572a243648b@nixpkgs.nixlore.dev>
In-Reply-To: <50047@nixpkgs.nixlore.dev>
References: <50047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50047/commits/0572a243648bd75be446f69c7507463113f6143e
X-GitHub-Login: stephengroat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/data.nix        | 7 +++++++
 .../networking/cluster/terraform-providers/providers.txt   | 3 +++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/data.nix b/pkgs/applications/networking/cluster/terraform-providers/data.nix
index 421fc652a328..26b6fad2f9fd 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/data.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/data.nix
@@ -651,4 +651,11 @@
       version = "0.0.1";
       sha256  = "00vz6qjq1pk39iqg4356b8g3c6slla9jifkv2knk46gc9q93q0lf";
     };
+  sumologic =
+    {
+      owner   = "sumologic";
+      repo    = "sumologic-terraform-provider";
+      version = "0.1.0";
+      sha256  = "1pdxgadx82k2vw6da6h564lbkdg5ss39d4bcj014fsk2jwsd03mw";
+    };
 }
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.txt b/pkgs/applications/networking/cluster/terraform-providers/providers.txt
index 16305b4b90c6..99248a3fe9fd 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.txt
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.txt
@@ -14,3 +14,6 @@ coreos/terraform-provider-matchbox
 
 # include terraform-provider-nixos
 tweag/terraform-provider-nixos
+
+# include sumologic-terraform-provider
+sumologic/sumologic-terraform-provider
