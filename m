From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] server-box: 1.0.1491 -> 1.0.2072
Date: Mon, 05 Oct 2026 06:37:30 +0000
Message-ID: <570402.patch.a61a3a2064af@nixpkgs.nixlore.dev>
In-Reply-To: <570402@nixpkgs.nixlore.dev>
References: <570402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570402/commits/a61a3a2064afa98770b11f194040cb1bb2f00315
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/se/server-box/Cargo.lock         | 8819 +++++++++++++++++
 pkgs/by-name/se/server-box/fl_lib-Cargo.lock  | 3700 +++++++
 .../se/server-box/fl_pi_llm-Cargo.lock        | 1840 ++++
 pkgs/by-name/se/server-box/git-hashes.json    |    8 +-
 pkgs/by-name/se/server-box/package.nix        |  167 +-
 pkgs/by-name/se/server-box/pubspec.lock.json  | 1268 ++-
 pkgs/by-name/se/server-box/rage-Cargo.lock    | 1542 +++
 7 files changed, 16976 insertions(+), 368 deletions(-)
 create mode 100644 pkgs/by-name/se/server-box/Cargo.lock
 create mode 100644 pkgs/by-name/se/server-box/fl_lib-Cargo.lock
 create mode 100644 pkgs/by-name/se/server-box/fl_pi_llm-Cargo.lock
 create mode 100644 pkgs/by-name/se/server-box/rage-Cargo.lock

[nixlore: this patch is 489055 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/se/server-box/Cargo.lock b/pkgs/by-name/se/server-box/Cargo.lock
diff --git a/pkgs/by-name/se/server-box/fl_lib-Cargo.lock b/pkgs/by-name/se/server-box/fl_lib-Cargo.lock
diff --git a/pkgs/by-name/se/server-box/fl_pi_llm-Cargo.lock b/pkgs/by-name/se/server-box/fl_pi_llm-Cargo.lock
diff --git a/pkgs/by-name/se/server-box/git-hashes.json b/pkgs/by-name/se/server-box/git-hashes.json
diff --git a/pkgs/by-name/se/server-box/package.nix b/pkgs/by-name/se/server-box/package.nix
diff --git a/pkgs/by-name/se/server-box/pubspec.lock.json b/pkgs/by-name/se/server-box/pubspec.lock.json
diff --git a/pkgs/by-name/se/server-box/rage-Cargo.lock b/pkgs/by-name/se/server-box/rage-Cargo.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/a61a3a2064afa98770b11f194040cb1bb2f00315.patch
