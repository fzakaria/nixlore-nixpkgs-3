From: "Eric Merritt" <eric@merritt.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] elixir: modify elixir to allow debug information
Date: Wed, 20 Apr 2016 21:11:18 +0000
Message-ID: <14858.patch.e214f29168a7@nixpkgs.nixlore.dev>
In-Reply-To: <14858@nixpkgs.nixlore.dev>
References: <14858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14858/commits/e214f29168a7c61f65fd960ba35a04b056f6b03c
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This modifies the elixir derivation to allow 'debugInfo' to be set. This
will build the elixir library with debug information and allow dializer
to be used it derivative projects
---
 .../development/beam-modules/hex-packages.nix | 12557 ++++++++++++----
 .../interpreters/elixir/default.nix           |     7 +-
 2 files changed, 9736 insertions(+), 2828 deletions(-)

[nixlore: this patch is 759404 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/beam-modules/hex-packages.nix b/pkgs/development/beam-modules/hex-packages.nix
diff --git a/pkgs/development/interpreters/elixir/default.nix b/pkgs/development/interpreters/elixir/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e214f29168a7c61f65fd960ba35a04b056f6b03c.patch
