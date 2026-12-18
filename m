From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus: 7.7 -> 7.8
Date: Fri, 18 Dec 2026 10:38:53 +0000
Message-ID: <604145.patch.3588799485be@nixpkgs.nixlore.dev>
In-Reply-To: <604145@nixpkgs.nixlore.dev>
References: <604145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604145/commits/3588799485be492e5aa1c8b8fea8f87b368cd86b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lxc/incus/releases/tag/v7.8.0
(cherry picked from commit bc4e8828fe9497b2be4f7b9651983980b2058f13)
---
 pkgs/by-name/in/incus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index b494a43f7013..5bd5ff3e15a6 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -1,7 +1,7 @@
 import ./generic.nix {
-  hash = "sha256-00qJ5OFGET00/8jTz2a+8lnQsvvFPxn0YBidAgP9mEI=";
-  version = "7.7.0";
-  vendorHash = "sha256-dPzySn5BTeGXpWnoM8wS4DcOQM+LE51aUi4eoZoWWkc=";
+  hash = "sha256-f/b8AGR2wfrWcRaNA+RGnDttv6en/DWU8tfRoXnBM/E=";
+  version = "7.8.0";
+  vendorHash = "sha256-ve3wnroS8Q7b1I9GFfyYfswFIPTvlc1jhyabgU7VXpo=";
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"
   ];
