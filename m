From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Lumo init at 1.9.0
Date: Wed, 25 Jul 2018 04:22:10 +0000
Message-ID: <44076.patch.0e134bfa3425@nixpkgs.nixlore.dev>
In-Reply-To: <44076@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076/commits/0e134bfa34255b80f2d4bba34dacc6e64cf746e8
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../clojurescript/lumo/default.nix            |  257 +
 .../interpreters/clojurescript/lumo/deps.edn  |   12 +
 .../interpreters/clojurescript/lumo/deps.nix  |  392 ++
 .../clojurescript/lumo/package.json           |   42 +
 .../node-packages/node-packages-v8.json       |    1 +
 .../node-packages/node-packages-v8.nix        | 4395 ++++++++++++++---
 pkgs/top-level/all-packages.nix               |    4 +
 7 files changed, 4444 insertions(+), 659 deletions(-)
 create mode 100644 pkgs/development/interpreters/clojurescript/lumo/default.nix
 create mode 100644 pkgs/development/interpreters/clojurescript/lumo/deps.edn
 create mode 100644 pkgs/development/interpreters/clojurescript/lumo/deps.nix
 create mode 100644 pkgs/development/interpreters/clojurescript/lumo/package.json

[nixlore: this patch is 292570 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/interpreters/clojurescript/lumo/default.nix b/pkgs/development/interpreters/clojurescript/lumo/default.nix
diff --git a/pkgs/development/interpreters/clojurescript/lumo/deps.edn b/pkgs/development/interpreters/clojurescript/lumo/deps.edn
diff --git a/pkgs/development/interpreters/clojurescript/lumo/deps.nix b/pkgs/development/interpreters/clojurescript/lumo/deps.nix
diff --git a/pkgs/development/interpreters/clojurescript/lumo/package.json b/pkgs/development/interpreters/clojurescript/lumo/package.json
diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0e134bfa34255b80f2d4bba34dacc6e64cf746e8.patch
