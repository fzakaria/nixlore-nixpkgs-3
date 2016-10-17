From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] melpa-packages: 2016-10-17
Date: Mon, 17 Oct 2016 20:41:07 +0000
Message-ID: <19632.patch.ff6300c995d5@nixpkgs.nixlore.dev>
In-Reply-To: <19632@nixpkgs.nixlore.dev>
References: <19632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19632/commits/ff6300c995d59737c13419d6acd091002589da35
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removals:
- aria2 :: Repository has been removed, recipe not yet updated, melpa issue opened
- aurora-theme :: Repository has been removed
- go-guru :: Code has moved, recipe not yet updated, melpa issue opened
- hipster-theme :: Repository has been removed
- mozc :: Repository doesn't clone
- puml-mode :: Removed in favor of plantuml-mode
- visible-mark :: Repository has been removed, recipe not yet updated, melpa issue opened
- xah-math-input :: Repository has a problem on disk, recipe not yet updated, melpa issue opened
---
 .../editors/emacs-modes/melpa-generated.nix   | 2496 +++++++++--------
 1 file changed, 1397 insertions(+), 1099 deletions(-)

[nixlore: this patch is 281566 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/melpa-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-generated.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ff6300c995d59737c13419d6acd091002589da35.patch
