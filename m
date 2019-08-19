From: "Michael Hudson" <huddo121@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: add bs-platform
Date: Mon, 19 Aug 2019 12:45:37 +0000
Message-ID: <66914.patch.074b9034aa10@nixpkgs.nixlore.dev>
In-Reply-To: <66914@nixpkgs.nixlore.dev>
References: <66914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66914/commits/074b9034aa10c11d041a36e1a50a360ded2fbac2
X-GitHub-Login: Huddo121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v10.nix         |    2 +-
 .../node-packages/composition-v12.nix         |    4 +-
 pkgs/development/node-packages/node-env.nix   |  152 +-
 .../node-packages/node-packages-v10.json      |    1 +
 .../node-packages/node-packages-v10.nix       | 4266 ++++++++++-------
 .../node-packages/node-packages-v12.nix       |   58 +-
 6 files changed, 2599 insertions(+), 1884 deletions(-)

[nixlore: this patch is 423910 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v10.nix b/pkgs/development/node-packages/composition-v10.nix
diff --git a/pkgs/development/node-packages/composition-v12.nix b/pkgs/development/node-packages/composition-v12.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/074b9034aa10c11d041a36e1a50a360ded2fbac2.patch
