From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beakerbrowser:init at 0.8.8
Date: Tue, 13 Aug 2019 16:37:25 +0000
Message-ID: <66571.patch.2a246026553a@nixpkgs.nixlore.dev>
In-Reply-To: <66571@nixpkgs.nixlore.dev>
References: <66571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66571/commits/2a246026553a7c31de5b3e6b7619a577214fbe89
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v10.nix         |    2 +-
 .../node-packages/composition-v12.nix         |    4 +-
 .../development/node-packages/default-v10.nix |    7 +
 pkgs/development/node-packages/node-env.nix   |  152 +-
 .../node-packages/node-packages-v10.json      |    3 +-
 .../node-packages/node-packages-v10.nix       | 3554 ++++++++++-------
 .../node-packages/node-packages-v12.nix       |   58 +-
 7 files changed, 2207 insertions(+), 1573 deletions(-)

[nixlore: this patch is 362934 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v10.nix b/pkgs/development/node-packages/composition-v10.nix
diff --git a/pkgs/development/node-packages/composition-v12.nix b/pkgs/development/node-packages/composition-v12.nix
diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2a246026553a7c31de5b3e6b7619a577214fbe89.patch
