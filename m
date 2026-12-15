From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm_1_12: 1.12.3 -> 1.12.4
Date: Tue, 15 Dec 2026 13:33:42 +0000
Message-ID: <602774.patch.ecbe29e758c5@nixpkgs.nixlore.dev>
In-Reply-To: <602774@nixpkgs.nixlore.dev>
References: <602774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602774/commits/ecbe29e758c504b5f34c023ae25b3a086db3cf43
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kanidm/kanidm/releases/tag/v1.12.4
(cherry picked from commit 6906949fbeaee1f10cbd69fa54ead8f842c1fbb1)
---
 pkgs/servers/kanidm/1_12.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/kanidm/1_12.nix b/pkgs/servers/kanidm/1_12.nix
index e7177991712c..0101b92fec6c 100644
--- a/pkgs/servers/kanidm/1_12.nix
+++ b/pkgs/servers/kanidm/1_12.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "1.12.3";
-  hash = "sha256-68CsQAeJn5jaujj2o33qNDN5UP6bNQp7NT8uSZO0c4c=";
-  cargoHash = "sha256-8MbZTfZ9v7ZeYgtiInQJVyvu5Qzwwx+K4SS2BI0UJio=";
+  version = "1.12.4";
+  hash = "sha256-lxy86Y0rke572SxHh/XeShMQ2tOr/qsErKJpvnaBJbE=";
+  cargoHash = "sha256-5V1bAhfvbiyCdkeX5Ct3Fa8fSMYK0OjtLxR7GlrKw58=";
 }
