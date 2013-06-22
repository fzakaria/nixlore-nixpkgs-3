From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/47] Add support for mixing manual and package.el packages.
Date: Sat, 22 Jun 2013 00:04:35 +0000
Message-ID: <664.patch.54d640e6cd49@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/54d640e6cd492036c74b043c19ee1dab7fa9eb46
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example: bbdb-ext depends on bbdb which is provided without
package.el.

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 .../scripts/generate-emacs-packages.el        |    27 +-
 pkgs/top-level/emacs-packages-generated.nix   | 10485 ++++++++++++++++
 pkgs/top-level/emacs-packages.nix             |   157 +-
 3 files changed, 10555 insertions(+), 114 deletions(-)
 create mode 100644 pkgs/top-level/emacs-packages-generated.nix

[nixlore: this patch is 316542 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/maintainers/scripts/generate-emacs-packages.el b/maintainers/scripts/generate-emacs-packages.el
diff --git a/pkgs/top-level/emacs-packages-generated.nix b/pkgs/top-level/emacs-packages-generated.nix
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/54d640e6cd492036c74b043c19ee1dab7fa9eb46.patch
