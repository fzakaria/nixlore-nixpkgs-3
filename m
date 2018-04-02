From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] melpa-packages: 2018-04-01
Date: Mon, 02 Apr 2018 12:04:28 +0000
Message-ID: <38328.patch.b801736b7587@nixpkgs.nixlore.dev>
In-Reply-To: <38328@nixpkgs.nixlore.dev>
References: <38328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38328/commits/b801736b75877c573ed667dbafcf62569c54c024
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removals:
 - anything*, helm-anything: removed from melpa
 - auth-password-store: renamed to auth-source-pass
 - cake*, ac-cake*: removed from melpa
 - imgur: removed from melpa
 - magit-rockstar: removed from melpa
 - mmm-mode: removed from melpa
 - org-fstree: removed from melpa
 - undo-tree: removed from melpa
---
 .../editors/emacs-modes/melpa-generated.nix   | 2534 ++++++++---------
 1 file changed, 1206 insertions(+), 1328 deletions(-)

[nixlore: this patch is 287483 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/melpa-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-generated.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b801736b75877c573ed667dbafcf62569c54c024.patch
