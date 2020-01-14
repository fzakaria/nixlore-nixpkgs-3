From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages: regenerate
Date: Tue, 14 Jan 2020 22:55:31 +0000
Message-ID: <77705.patch.73ce5f44f2f1@nixpkgs.nixlore.dev>
In-Reply-To: <77705@nixpkgs.nixlore.dev>
References: <77705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77705/commits/73ce5f44f2f13039846f76d3dfa9e05b95642686
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-env.nix   |    2 +-
 .../node-packages/node-packages-v10.nix       | 6500 ++++++++---------
 .../node-packages/node-packages-v12.nix       |   72 +-
 .../node-packages/node-packages-v13.nix       |   60 +-
 4 files changed, 3185 insertions(+), 3449 deletions(-)

[nixlore: this patch is 551553 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
diff --git a/pkgs/development/node-packages/node-packages-v13.nix b/pkgs/development/node-packages/node-packages-v13.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/73ce5f44f2f13039846f76d3dfa9e05b95642686.patch
