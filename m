From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Reset: Use node2nix generated foo
Date: Tue, 31 Oct 2017 19:00:07 +0000
Message-ID: <31052.patch.572655413331@nixpkgs.nixlore.dev>
In-Reply-To: <31052@nixpkgs.nixlore.dev>
References: <31052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31052/commits/572655413331ac7e717576612f080368d23a075f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/patchwork/default.nix          |   38 +-
 .../networking/patchwork/node-env.nix         |  349 +
 .../networking/patchwork/node-packages.nix    | 9469 +++++++++++++++++
 3 files changed, 9829 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/applications/networking/patchwork/node-env.nix
 create mode 100644 pkgs/applications/networking/patchwork/node-packages.nix

[nixlore: this patch is 365312 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/patchwork/default.nix b/pkgs/applications/networking/patchwork/default.nix
diff --git a/pkgs/applications/networking/patchwork/node-env.nix b/pkgs/applications/networking/patchwork/node-env.nix
diff --git a/pkgs/applications/networking/patchwork/node-packages.nix b/pkgs/applications/networking/patchwork/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/572655413331ac7e717576612f080368d23a075f.patch
