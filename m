From: "Thomas Depierre" <depierre.thomas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam-modules/hex-snapshot: remove
Date: Sat, 19 Oct 2019 15:46:52 +0000
Message-ID: <71393.patch.8de4654d4b10@nixpkgs.nixlore.dev>
In-Reply-To: <71393@nixpkgs.nixlore.dev>
References: <71393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71393/commits/8de4654d4b108ae11a02dc39bdf0366202fe113b
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package set is not maintained. It is also not used by most of the
BEAM community. Removing it to allow a more useful set of tools fit to
the BEAM community in Nixpkgs.
---
 doc/languages-frameworks/beam.xml             |   307 +-
 nixos/doc/manual/release-notes/rl-2003.xml    |     5 +
 pkgs/development/beam-modules/build-mix.nix   |     4 +-
 pkgs/development/beam-modules/default.nix     |    10 +-
 .../development/beam-modules/hex-packages.nix | 37751 ----------------
 .../beam-modules/hex-registry-snapshot.nix    |    27 -
 pkgs/development/beam-modules/mix-bootstrap   |     6 +-
 .../tools/build-managers/rebar3/default.nix   |    10 +-
 .../rebar3/rebar3-nix-bootstrap               |    45 +-
 pkgs/top-level/all-packages.nix               |     6 +-
 10 files changed, 41 insertions(+), 38130 deletions(-)
 delete mode 100644 pkgs/development/beam-modules/hex-packages.nix
 delete mode 100644 pkgs/development/beam-modules/hex-registry-snapshot.nix

[nixlore: this patch is 1235624 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/beam.xml b/doc/languages-frameworks/beam.xml
diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
diff --git a/pkgs/development/beam-modules/hex-packages.nix b/pkgs/development/beam-modules/hex-packages.nix
diff --git a/pkgs/development/beam-modules/hex-registry-snapshot.nix b/pkgs/development/beam-modules/hex-registry-snapshot.nix
diff --git a/pkgs/development/beam-modules/mix-bootstrap b/pkgs/development/beam-modules/mix-bootstrap
diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
diff --git a/pkgs/development/tools/build-managers/rebar3/rebar3-nix-bootstrap b/pkgs/development/tools/build-managers/rebar3/rebar3-nix-bootstrap
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8de4654d4b108ae11a02dc39bdf0366202fe113b.patch
