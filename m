From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-terminal: 0.19.1 -> 0.19.3
Date: Wed, 16 Dec 2026 08:49:45 +0000
Message-ID: <603109.patch.673f0673d0d4@nixpkgs.nixlore.dev>
In-Reply-To: <603109@nixpkgs.nixlore.dev>
References: <603109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603109/commits/673f0673d0d4f11a7b5d79259381f79219de15e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-terminal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open-terminal/package.nix b/pkgs/by-name/op/open-terminal/package.nix
index d1ec3c3cea2e..cd59e8dfd072 100644
--- a/pkgs/by-name/op/open-terminal/package.nix
+++ b/pkgs/by-name/op/open-terminal/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "open-terminal";
-  version = "0.19.1";
+  version = "0.19.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-terminal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QL9dK6ArTfYBVbS66FfrHtyCeaNqFQoHw23fbG4RA/g=";
+    hash = "sha256-15ppcNV1dYCd0jBcA8ZvLIPqHeGQgMC3NTTRNhwjXBE=";
   };
 
   build-system = with python3Packages; [ hatchling ];
