From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] melpa-stable-packages 2016-01-18
Date: Fri, 15 Jan 2016 23:02:18 +0000
Message-ID: <12410.patch.7c42f9a20028@nixpkgs.nixlore.dev>
In-Reply-To: <12410@nixpkgs.nixlore.dev>
References: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410/commits/7c42f9a20028a796d66fb4569d81a24917565857
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MELPA Stable package expressions are now generated in one file to
improve evaluation performance.
---
 .../emacs-modes/melpa-stable-generated.nix    | 26460 ++++++++++++++++
 .../emacs-modes/melpa-stable-packages.json    | 20813 ------------
 .../emacs-modes/melpa-stable-packages.nix     |   182 +-
 3 files changed, 26593 insertions(+), 20862 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/melpa-stable-packages.json

[nixlore: this patch is 1830512 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix
diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.json b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.json
diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7c42f9a20028a796d66fb4569d81a24917565857.patch
