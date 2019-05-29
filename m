From: "Matthew Piziak" <matthew.piziak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: regenerate
Date: Wed, 29 May 2019 14:38:55 +0000
Message-ID: <62221.patch.24e623f3f131@nixpkgs.nixlore.dev>
In-Reply-To: <62221@nixpkgs.nixlore.dev>
References: <62221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62221/commits/24e623f3f131c99854d6efab8508a14f799f3d66
X-GitHub-Login: matthew-piziak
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
