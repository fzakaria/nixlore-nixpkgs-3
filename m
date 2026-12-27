From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.charliermarsh.ruff: 2026.100.0 -> 2026.102.0
Date: Sun, 27 Dec 2026 01:21:11 +0000
Message-ID: <607842.patch.75a0de713c8c@nixpkgs.nixlore.dev>
In-Reply-To: <607842@nixpkgs.nixlore.dev>
References: <607842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607842/commits/75a0de713c8c4d8932c0f848bf9ebee46fac3c7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/charliermarsh.ruff/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
index 106fab846877..24b318f75dd7 100644
--- a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-cSPi2dDnGVcNA3fuNVSkM8LBssVa6JhMfn4l/Ao2BA8=";
+          hash = "sha256-Emc52vWrB3c6jfCaogmI1AYLEmb4Em6fZXQPz05InlY=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-9rkSDhOQQHStdUcd5VQAWIeAXptseqW0+CiKgAwW4dA=";
+          hash = "sha256-xarqqRXvH5An5XsYG80T6ApUIzqxOE+6ENyK391cId4=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-Hkh9GOM7GCo2MO+Y3uUe70EexAOInfjm+t0+CLzMLzI=";
+          hash = "sha256-MLo1HS0j/qA0zGJx2kJLF2DAcKkXaBCQrQxtn2cyBV0=";
         };
       };
     in
     {
       name = "ruff";
       publisher = "charliermarsh";
-      version = "2026.100.0";
+      version = "2026.102.0";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
