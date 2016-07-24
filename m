From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP
Date: Sun, 24 Jul 2016 19:33:00 +0000
Message-ID: <17240.patch.2f62e249646e@nixpkgs.nixlore.dev>
In-Reply-To: <17240@nixpkgs.nixlore.dev>
References: <17240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17240/commits/2f62e249646e741422f4a2b3c6e4492a18370401
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix     |    48 +-
 .../development/beam-modules/hex-packages.nix | 73080 ++++++++--------
 pkgs/development/beam-modules/lib.nix         |    17 +
 .../development/interpreters/elixir/1.2.6.nix |     6 +
 .../development/interpreters/elixir/1.3.1.nix |     6 +
 .../interpreters/elixir/default.nix           |    71 -
 .../interpreters/elixir/generic-builder.nix   |    98 +
 pkgs/development/interpreters/erlang/R16.nix  |    52 +-
 pkgs/development/interpreters/erlang/R17.nix  |    69 +-
 pkgs/development/interpreters/erlang/R18.nix  |    96 +-
 pkgs/development/interpreters/erlang/R19.nix  |   100 +-
 .../interpreters/erlang/generic-builder.nix   |   118 +
 pkgs/top-level/all-packages.nix               |   134 +-
 pkgs/top-level/beam-packages.nix              |    52 +
 14 files changed, 36967 insertions(+), 36980 deletions(-)
 create mode 100644 pkgs/development/beam-modules/lib.nix
 create mode 100644 pkgs/development/interpreters/elixir/1.2.6.nix
 create mode 100644 pkgs/development/interpreters/elixir/1.3.1.nix
 delete mode 100644 pkgs/development/interpreters/elixir/default.nix
 create mode 100644 pkgs/development/interpreters/elixir/generic-builder.nix
 create mode 100644 pkgs/development/interpreters/erlang/generic-builder.nix
 create mode 100644 pkgs/top-level/beam-packages.nix

[nixlore: this patch is 2381971 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
diff --git a/pkgs/development/beam-modules/hex-packages.nix b/pkgs/development/beam-modules/hex-packages.nix
diff --git a/pkgs/development/beam-modules/lib.nix b/pkgs/development/beam-modules/lib.nix
diff --git a/pkgs/development/interpreters/elixir/1.2.6.nix b/pkgs/development/interpreters/elixir/1.2.6.nix
diff --git a/pkgs/development/interpreters/elixir/1.3.1.nix b/pkgs/development/interpreters/elixir/1.3.1.nix
diff --git a/pkgs/development/interpreters/elixir/default.nix b/pkgs/development/interpreters/elixir/default.nix
diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
diff --git a/pkgs/development/interpreters/erlang/R16.nix b/pkgs/development/interpreters/erlang/R16.nix
diff --git a/pkgs/development/interpreters/erlang/R17.nix b/pkgs/development/interpreters/erlang/R17.nix
diff --git a/pkgs/development/interpreters/erlang/R18.nix b/pkgs/development/interpreters/erlang/R18.nix
diff --git a/pkgs/development/interpreters/erlang/R19.nix b/pkgs/development/interpreters/erlang/R19.nix
diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2f62e249646e741422f4a2b3c6e4492a18370401.patch
