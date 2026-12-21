From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.astral-sh.ty: 2026.132.0 -> 2026.136.0
Date: Mon, 21 Dec 2026 11:05:15 +0000
Message-ID: <605442.patch.d98df1ba6b0d@nixpkgs.nixlore.dev>
In-Reply-To: <605442@nixpkgs.nixlore.dev>
References: <605442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605442/commits/d98df1ba6b0d2382f9ae5e62197e7495a6860bec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/astral-sh.ty/default.nix    | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix b/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
index 0d01e99252c4..1a9589d05182 100644
--- a/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-JQtrHBkLncuncSQGQ6K3gyskTBK29pyB6XNUkDZDWA0=";
+          hash = "sha256-p8Z0St4PzQSP8VEz6eLEn/LPFaVgU35qzgked8KtrzM=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-uw/uBHbk09DEeu0rECMXVULjEPw9QYVk1NMTKkjiZAw=";
+          hash = "sha256-KhMo5yZ00rW4XOeZy1X9dGJRx/cUlna4/hAnJkSbj4o=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-tJWtJ/3ga9Xd4E4yUtXnCdwoina/GXkpJaox2t9cSN0=";
+          hash = "sha256-DijHBs6rj+haw2ipQ8kj4dnZq7eq1186rBjE6PY26b0=";
         };
       };
     in
     {
       name = "ty";
       publisher = "astral-sh";
-      version = "2026.132.0";
+      version = "2026.136.0";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
