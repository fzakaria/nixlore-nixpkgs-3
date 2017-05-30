From: "Stefhen Hovland" <stefhen.hovland+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added json-server-0.10.1
Date: Tue, 30 May 2017 23:38:38 +0000
Message-ID: <26266.patch.dd2aeb0cbf98@nixpkgs.nixlore.dev>
In-Reply-To: <26266@nixpkgs.nixlore.dev>
References: <26266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26266/commits/dd2aeb0cbf98ed6a114609bc79f84cbb9ff745f7
X-GitHub-Login: res0nat0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v4.nix          |     4 +-
 .../node-packages/composition-v6.nix          |     2 +-
 pkgs/development/node-packages/node-env.nix   |   160 +-
 .../node-packages/node-packages-v4.nix        |   491 +-
 .../node-packages/node-packages-v6.json       |     1 +
 .../node-packages/node-packages-v6.nix        | 16427 ++++++++--------
 6 files changed, 8759 insertions(+), 8326 deletions(-)

[nixlore: this patch is 860211 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v4.nix b/pkgs/development/node-packages/composition-v4.nix
diff --git a/pkgs/development/node-packages/composition-v6.nix b/pkgs/development/node-packages/composition-v6.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.json b/pkgs/development/node-packages/node-packages-v6.json
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/dd2aeb0cbf98ed6a114609bc79f84cbb9ff745f7.patch
