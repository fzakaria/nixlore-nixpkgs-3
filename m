From: "Stephen" <stephengroat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sumologic-terraform-provider: 0.1.0 -> 0.2.1
Date: Fri, 09 Nov 2018 18:13:49 +0000
Message-ID: <50047.patch.01e013b23321@nixpkgs.nixlore.dev>
In-Reply-To: <50047@nixpkgs.nixlore.dev>
References: <50047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50047/commits/01e013b23321807380dacd2c2d1331ea86623f27
X-GitHub-Login: stephengroat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/data.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/data.nix b/pkgs/applications/networking/cluster/terraform-providers/data.nix
index 26b6fad2f9fd..d1f8baa35292 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/data.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/data.nix
@@ -655,7 +655,7 @@
     {
       owner   = "sumologic";
       repo    = "sumologic-terraform-provider";
-      version = "0.1.0";
-      sha256  = "1pdxgadx82k2vw6da6h564lbkdg5ss39d4bcj014fsk2jwsd03mw";
+      version = "0.2.1";
+      sha256  = "0i44wr13qpbdbl8f3596jqhlzsfdl29y8vw8x4ghwc99xfrn5v6y";
     };
 }
