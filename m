From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dufs: 0.47.0 -> 0.49.0
Date: Mon, 28 Dec 2026 02:46:53 +0000
Message-ID: <608310.patch.bb0643bd347a@nixpkgs.nixlore.dev>
In-Reply-To: <608310@nixpkgs.nixlore.dev>
References: <608310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608310/commits/bb0643bd347a033a358e2f97aa34375367aeb0f1
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sigoden/dufs/compare/v0.47.0...v0.49.0
Changelog: https://github.com/sigoden/dufs/blob/v0.49.0/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/du/dufs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dufs/package.nix b/pkgs/by-name/du/dufs/package.nix
index 8c7b03b54d8d..e8f19071b126 100644
--- a/pkgs/by-name/du/dufs/package.nix
+++ b/pkgs/by-name/du/dufs/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dufs";
-  version = "0.47.0";
+  version = "0.49.0";
 
   src = fetchFromGitHub {
     owner = "sigoden";
     repo = "dufs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wGRu0E4uAlNtBIZ7C9O0S9VAjQjdn2M0/KV8mqgQWDU=";
+    hash = "sha256-zpV6gqMoaJp5+1du24NFCS4OLO5aAHeBuvk3L7P+9Fw=";
   };
 
-  cargoHash = "sha256-DFJjJ8e3EdNC+4AcSXwNPOvJ6rbb7wZR44gmyZzDI2o=";
+  cargoHash = "sha256-uFBke7zGG7c0Pk/MbJa4VkEhxWgJquPFPXrnIj/bN9I=";
 
   nativeBuildInputs = [ installShellFiles ];
 
