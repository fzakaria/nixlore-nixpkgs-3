From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo: 17.0.4 -> 17.0.5
Date: Wed, 23 Dec 2026 22:47:05 +0000
Message-ID: <606680.patch.e9ba8a950bdf@nixpkgs.nixlore.dev>
In-Reply-To: <606680@nixpkgs.nixlore.dev>
References: <606680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606680/commits/e9ba8a950bdf72cb6553e290098ea1bb095adc5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/src/branch/forgejo/release-notes-published/17.0.5.md

(cherry picked from commit f3886fcf0e8bbe7e39b0caac65d41808be4a379d)
---
 pkgs/by-name/fo/forgejo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index 091a8fb18d33..03d6967b2354 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "17.0.4";
-  hash = "sha256-VXA++imP5V3GT8isF+8JnISPUO4DGpGLcLUePZNn1yY=";
+  version = "17.0.5";
+  hash = "sha256-tl0CDBu7p/Ndjc7LrG38OTzF9ZZL/vLapU+MQNmC8o0=";
   npmDepsHash = "sha256-DpKuQ+jVijX0BdldFjkS+8nseJ5DXR4xw+PHGBwHKLQ=";
   vendorHash = "sha256-ijZs27g3zv1ND1dcxhEzAZSoZWcOP0OTI7lvqhRNrwA=";
   lts = false;
