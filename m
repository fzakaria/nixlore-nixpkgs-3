From: "Teodoro Freund" <teodoro.freund@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added the makam package to the nodePackages
Date: Thu, 29 Aug 2019 15:41:26 +0000
Message-ID: <67703.patch.ef9535894762@nixpkgs.nixlore.dev>
In-Reply-To: <67703@nixpkgs.nixlore.dev>
References: <67703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67703/commits/ef953589476203ff72a7b69eaab685c46b799ad8
X-GitHub-Login: teofr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the generated files.
---
 .../development/node-packages/default-v12.nix |    8 +
 .../node-packages/node-packages-v10.nix       | 4459 +++++++++--------
 .../node-packages/node-packages-v12.json      |    1 +
 .../node-packages/node-packages-v12.nix       |   91 +-
 4 files changed, 2444 insertions(+), 2115 deletions(-)

[nixlore: this patch is 430748 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/default-v12.nix b/pkgs/development/node-packages/default-v12.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.json b/pkgs/development/node-packages/node-packages-v12.json
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ef953589476203ff72a7b69eaab685c46b799ad8.patch
