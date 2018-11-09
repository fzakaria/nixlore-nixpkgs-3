From: "Stephen" <stephengroat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] update to latest version
Date: Fri, 09 Nov 2018 18:13:51 +0000
Message-ID: <50047.patch.884192af3a1e@nixpkgs.nixlore.dev>
In-Reply-To: <50047@nixpkgs.nixlore.dev>
References: <50047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50047/commits/884192af3a1e826c3f9de8f24c75386f03a01a03
X-GitHub-Login: stephengroat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/data.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/data.nix b/pkgs/applications/networking/cluster/terraform-providers/data.nix
index 885558c5dd88..5c30ceffe6df 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/data.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/data.nix
@@ -669,7 +669,7 @@
     {
       owner   = "sumologic";
       repo    = "sumologic-terraform-provider";
-      version = "0.2.1";
-      sha256  = "0i44wr13qpbdbl8f3596jqhlzsfdl29y8vw8x4ghwc99xfrn5v6y";
+      version = "1.0.0";
+      sha256  = "1mfa83glz2i98nsg6x2dnc9ymxnpbh5vrlh280zjajs0cbrr57vs";
     };
 }
