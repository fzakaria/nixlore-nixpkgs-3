From: "Bernardo Meurer" <meurerbernardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer: 2020-04-20 -> 2020-05-18
Date: Thu, 21 May 2020 06:08:46 +0000
Message-ID: <88481.patch.a7bc7052a966@nixpkgs.nixlore.dev>
In-Reply-To: <88481@nixpkgs.nixlore.dev>
References: <88481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88481/commits/a7bc7052a96657d5b35f2ebf748432c87db5a392
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v10.nix       | 5378 +++++++++--------
 .../node-packages/node-packages-v12.nix       |  144 +-
 .../node-packages/node-packages-v13.nix       |  113 +-
 .../tools/rust/rust-analyzer/default.nix      |    6 +-
 .../rust-analyzer/build-deps/package.json     |   21 +-
 5 files changed, 2921 insertions(+), 2741 deletions(-)

[nixlore: this patch is 515014 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
diff --git a/pkgs/development/node-packages/node-packages-v13.nix b/pkgs/development/node-packages/node-packages-v13.nix
diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/build-deps/package.json b/pkgs/misc/vscode-extensions/rust-analyzer/build-deps/package.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/a7bc7052a96657d5b35f2ebf748432c87db5a392.patch
