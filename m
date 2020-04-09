From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dat-fox-helper: init at 0.2.1
Date: Thu, 09 Apr 2020 09:21:44 +0000
Message-ID: <84791.patch.8bd613e591f0@nixpkgs.nixlore.dev>
In-Reply-To: <84791@nixpkgs.nixlore.dev>
References: <84791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84791/commits/8bd613e591f0687d7359ca90521b756a0e9829c9
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/wrapper.nix   |    2 +
 .../development/node-packages/default-v10.nix |   16 +
 .../node-packages/node-packages-v10.json      |    1 +
 .../node-packages/node-packages-v10.nix       | 4340 ++++++++++-------
 .../node-packages/node-packages-v12.nix       |   60 +-
 .../node-packages/node-packages-v13.nix       |   40 +-
 pkgs/top-level/aliases.nix                    |    1 +
 7 files changed, 2768 insertions(+), 1692 deletions(-)

[nixlore: this patch is 379417 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
diff --git a/pkgs/development/node-packages/node-packages-v13.nix b/pkgs/development/node-packages/node-packages-v13.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8bd613e591f0687d7359ca90521b756a0e9829c9.patch
