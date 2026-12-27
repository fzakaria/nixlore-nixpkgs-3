From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.ssh: 2.0.9 -> 2.0.10
Date: Sun, 27 Dec 2026 04:45:58 +0000
Message-ID: <607913.patch.cc1d5d408795@nixpkgs.nixlore.dev>
In-Reply-To: <607913@nixpkgs.nixlore.dev>
References: <607913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607913/commits/cc1d5d40879526ddabe062abf105264b3d266ed5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 3ad331417c56..a2e3b784f29a 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -350,9 +350,9 @@
 
   ssh = mkAzExtension rec {
     pname = "ssh";
-    version = "2.0.9";
+    version = "2.0.10";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/ssh-${version}-py3-none-any.whl";
-    hash = "sha256-OdE4FZckAeM0eFI5/QPBtLJnCIs7fQF/M47B7ULqxFY=";
+    hash = "sha256-D9yByuiU3bqNSsY0Zr1fbrOHVflkz+tmWnelsow5lmg=";
     description = "SSH into Azure VMs using RBAC and AAD OpenSSH Certificates";
     propagatedBuildInputs = with python3Packages; [
       oras
