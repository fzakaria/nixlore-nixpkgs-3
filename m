From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.charliermarsh.ruff: 2026.98.0 -> 2026.100.0
Date: Tue, 15 Dec 2026 02:41:34 +0000
Message-ID: <602613.patch.4386e0adc506@nixpkgs.nixlore.dev>
In-Reply-To: <602613@nixpkgs.nixlore.dev>
References: <602613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602613/commits/4386e0adc506b6315b3daa39831a15e9c8059a71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215024134.br-vT24t7Fa5atn0B9pc8VmQpeZ8O4f49vkgj717iw8@z>

---
 .../vscode/extensions/charliermarsh.ruff/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
index b278b8e4f0ef..106fab846877 100644
--- a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-hSal8N1kuh1/a7huM7iecF/fe8oyMVCaRaf2DMBM3W0=";
+          hash = "sha256-cSPi2dDnGVcNA3fuNVSkM8LBssVa6JhMfn4l/Ao2BA8=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-0SoKPfFWrrtL8nnlzXUpcLxnKB43e8eRmQ9W7sjlhPg=";
+          hash = "sha256-9rkSDhOQQHStdUcd5VQAWIeAXptseqW0+CiKgAwW4dA=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-l2vnueTmF+f/hgXP8eaIdZVmBExMIShv/PUv5AHQeyA=";
+          hash = "sha256-Hkh9GOM7GCo2MO+Y3uUe70EexAOInfjm+t0+CLzMLzI=";
         };
       };
     in
     {
       name = "ruff";
       publisher = "charliermarsh";
-      version = "2026.98.0";
+      version = "2026.100.0";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
