From: "Nimesha Nishadhi" <39020370+nime123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create ret
Date: Sat, 27 Oct 2018 17:00:16 +0000
Message-ID: <49286.patch.de0a6d4ace7d@nixpkgs.nixlore.dev>
In-Reply-To: <49286@nixpkgs.nixlore.dev>
References: <49286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49286/commits/de0a6d4ace7d63734b3d47b1dcc0d6a403a895b3
X-GitHub-Login: nimesha-nishadhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is last
---
 ret | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 ret

diff --git a/ret b/ret
new file mode 100644
index 000000000000..9c968c87d3ff
--- /dev/null
+++ b/ret
@@ -0,0 +1,17 @@
+**/deps.nix linguist-generated
+**/node-packages.nix linguist-generated
+
+packages/applications/editors/emacs-modes/*-generated.nix linguist-generated
+packages/development/r-modules/*-packages.nix linguist-generated
+packages/development/haskell-modules/hackage-packages.nix linguist-generated
+packages/development/beam-modules/hex-packages.nix linguist-generated
+
+doc/** linguist-documentation
+doc/default.nix linguist-documentation=false
+
+nixos/doc/** linguist-documentation
+nixos/doc/default.nix linguist-documentation=false
+
+nixos/modules/module-list.nix merge=union
+# packages/top-level/all-packages.nix merge=union
+
