From: "Matthew Piziak" <matthew.piziak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] nodePackages: regenerate
Date: Fri, 31 May 2019 12:49:55 +0000
Message-ID: <62304.patch.24e623f3f131@nixpkgs.nixlore.dev>
In-Reply-To: <62304@nixpkgs.nixlore.dev>
References: <62304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62304/commits/24e623f3f131c99854d6efab8508a14f799f3d66
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v10.nix       | 5484 +++++++++--------
 .../node-packages/node-packages-v8.nix        | 4522 +++++++++++++-
 2 files changed, 7401 insertions(+), 2605 deletions(-)

[nixlore: this patch is 664985 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/24e623f3f131c99854d6efab8508a14f799f3d66.patch
