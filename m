From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] top-level: get rid of npm2nix build
Date: Tue, 14 Nov 2017 11:12:46 +0000
Message-ID: <31655.patch.daf76db4a57b@nixpkgs.nixlore.dev>
In-Reply-To: <31655@nixpkgs.nixlore.dev>
References: <31655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31655/commits/daf76db4a57b914e1e2307f782e4b1106a074703
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/node-packages-generated.nix | 53358 -------------------
 pkgs/top-level/node-packages.json          |   192 -
 pkgs/top-level/node-packages.nix           |   102 -
 3 files changed, 53652 deletions(-)
 delete mode 100644 pkgs/top-level/node-packages-generated.nix
 delete mode 100644 pkgs/top-level/node-packages.json
 delete mode 100644 pkgs/top-level/node-packages.nix

[nixlore: this patch is 1734373 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
diff --git a/pkgs/top-level/node-packages.nix b/pkgs/top-level/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/daf76db4a57b914e1e2307f782e4b1106a074703.patch
