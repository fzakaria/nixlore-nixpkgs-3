From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] melpa-packages 2016-01-18
Date: Fri, 15 Jan 2016 23:02:17 +0000
Message-ID: <12410.patch.3bd6edf0e229@nixpkgs.nixlore.dev>
In-Reply-To: <12410@nixpkgs.nixlore.dev>
References: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410/commits/3bd6edf0e229036d96df24a0f605aa4afa45236f
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MELPA package expressions are now generated in a single file to
improve evaluation performance.
---
 .../editors/emacs-modes/melpa-generated.nix   | 60036 ++++++++++++++++
 .../editors/emacs-modes/melpa-packages.json   | 46627 ------------
 .../editors/emacs-modes/melpa-packages.nix    |   207 +-
 3 files changed, 60194 insertions(+), 46676 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs-modes/melpa-generated.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/melpa-packages.json

[nixlore: this patch is 4185029 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/melpa-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-generated.nix
diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.json b/pkgs/applications/editors/emacs-modes/melpa-packages.json
diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3bd6edf0e229036d96df24a0f605aa4afa45236f.patch
