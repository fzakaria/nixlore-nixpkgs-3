From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] jupyterKernels.javascript: init at 5.0.20
Date: Wed, 21 Feb 2018 19:49:41 +0000
Message-ID: <35290.patch.343b5979ac49@nixpkgs.nixlore.dev>
In-Reply-To: <35290@nixpkgs.nixlore.dev>
References: <35290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35290/commits/343b5979ac493b36aeaa8e61160049a0e1f28aee
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/jupyterKernels/default.nix           |    13 +
 .../node-packages/composition-v6.nix          |     2 +-
 .../node-packages/composition-v8.nix          |     2 +-
 pkgs/development/node-packages/default-v8.nix |     7 +
 .../node-packages/node-packages-v6.nix        | 57936 ++++++++--------
 .../node-packages/node-packages-v8.json       |     1 +
 .../node-packages/node-packages-v8.nix        |  5452 +-
 7 files changed, 31898 insertions(+), 31515 deletions(-)

[nixlore: this patch is 2879660 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/misc/jupyterKernels/default.nix b/pkgs/development/misc/jupyterKernels/default.nix
diff --git a/pkgs/development/node-packages/composition-v6.nix b/pkgs/development/node-packages/composition-v6.nix
diff --git a/pkgs/development/node-packages/composition-v8.nix b/pkgs/development/node-packages/composition-v8.nix
diff --git a/pkgs/development/node-packages/default-v8.nix b/pkgs/development/node-packages/default-v8.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/343b5979ac493b36aeaa8e61160049a0e1f28aee.patch
