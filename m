From: "Pradyuman Vig" <me@pradyuman.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postmark-cli: init in nodePackages
Date: Fri, 16 Aug 2019 21:21:11 +0000
Message-ID: <66733.patch.eda63319b49f@nixpkgs.nixlore.dev>
In-Reply-To: <66733@nixpkgs.nixlore.dev>
References: <66733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66733/commits/eda63319b49fa0df2d064e3b7fc6f3262685388e
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v10.nix         |    2 +-
 .../node-packages/composition-v12.nix         |    4 +-
 pkgs/development/node-packages/node-env.nix   |  152 +-
 .../node-packages/node-packages-v10.json      |    1 +
 .../node-packages/node-packages-v10.nix       | 4254 ++++++++++-------
 .../node-packages/node-packages-v12.nix       |   58 +-
 6 files changed, 2716 insertions(+), 1755 deletions(-)

[nixlore: this patch is 410135 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v10.nix b/pkgs/development/node-packages/composition-v10.nix
diff --git a/pkgs/development/node-packages/composition-v12.nix b/pkgs/development/node-packages/composition-v12.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/eda63319b49fa0df2d064e3b7fc6f3262685388e.patch
