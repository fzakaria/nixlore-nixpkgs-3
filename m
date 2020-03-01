From: "Thibault Gagnaux" <thibault@gagnaux.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Corrects comment: `build-use-chroot` is the same as `sandbox`.
Date: Sun, 01 Mar 2020 15:02:42 +0000
Message-ID: <81443.patch.655dff2ef025@nixpkgs.nixlore.dev>
In-Reply-To: <81443@nixpkgs.nixlore.dev>
References: <81443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81443/commits/655dff2ef02584a0c07a3f6e0e31c80580d69df0
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/iterm2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/iterm2/default.nix b/pkgs/applications/misc/iterm2/default.nix
index db60644bfbbc..cabe306defc8 100644
--- a/pkgs/applications/misc/iterm2/default.nix
+++ b/pkgs/applications/misc/iterm2/default.nix
@@ -4,8 +4,8 @@
  This derivation is impure: it relies on an Xcode toolchain being installed
  and available in the expected place. The values of sandboxProfile
  are copied pretty directly from the MacVim derivation, which
- is also impure. In order to build you at least need the `build-use-chroot`
- option set to `relaxed` or set the `sandbox` option to `false`.
+ is also impure. In order to build you at least need the `sandbox`
+ option set to `relaxed` or `false`.
  */
 
 stdenv.mkDerivation rec {
