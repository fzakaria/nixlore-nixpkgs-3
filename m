From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/69] nodePackages: meguca: use node2nix 1.6.0
Date: Mon, 02 Jul 2018 21:58:20 +0000
Message-ID: <42887.patch.70acec8ae555@nixpkgs.nixlore.dev>
In-Reply-To: <42887@nixpkgs.nixlore.dev>
References: <42887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42887/commits/70acec8ae5555742671b379e32140c29d3c87169
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v10.nix         |    4 +-
 .../node-packages/composition-v6.nix          |    2 +-
 .../node-packages/composition-v8.nix          |    2 +-
 pkgs/development/node-packages/node-env.nix   |   81 +-
 .../node-packages/node-packages-v10.nix       |   64 +-
 .../node-packages/node-packages-v6.nix        | 7205 ++++++++++-------
 .../node-packages/node-packages-v8.nix        | 1164 +--
 7 files changed, 4903 insertions(+), 3619 deletions(-)

[nixlore: this patch is 891405 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v10.nix b/pkgs/development/node-packages/composition-v10.nix
diff --git a/pkgs/development/node-packages/composition-v6.nix b/pkgs/development/node-packages/composition-v6.nix
diff --git a/pkgs/development/node-packages/composition-v8.nix b/pkgs/development/node-packages/composition-v8.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/70acec8ae5555742671b379e32140c29d3c87169.patch
