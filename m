From: "Rimapus" <matthias.y@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] octo: fix file modes
Date: Wed, 30 Dec 2026 13:23:58 +0000
Message-ID: <609425.patch.2126270e4a7f@nixpkgs.nixlore.dev>
In-Reply-To: <609425@nixpkgs.nixlore.dev>
References: <609425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609425/commits/2126270e4a7f385844f7d758ce0c9568eec24239
X-GitHub-Login: Rimapus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230132358.eM_E9ZtiZnCahsUsFt63x5Qm745VjG2GlxxrqiitYPM@z>

Assisted-by: OpenCode (hy4-flash-free)
---
 nixos/modules/services/audio/octo.nix        | 0
 pkgs/by-name/oc/octo-yt-dlp-shim/package.nix | 0
 pkgs/by-name/oc/octo/Cargo.lock              | 0
 pkgs/by-name/oc/octo/package.nix             | 0
 4 files changed, 0 insertions(+), 0 deletions(-)
 mode change 100755 => 100644 nixos/modules/services/audio/octo.nix
 mode change 100755 => 100644 pkgs/by-name/oc/octo-yt-dlp-shim/package.nix
 mode change 100755 => 100644 pkgs/by-name/oc/octo/Cargo.lock
 mode change 100755 => 100644 pkgs/by-name/oc/octo/package.nix

diff --git a/nixos/modules/services/audio/octo.nix b/nixos/modules/services/audio/octo.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/oc/octo-yt-dlp-shim/package.nix b/pkgs/by-name/oc/octo-yt-dlp-shim/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/oc/octo/Cargo.lock b/pkgs/by-name/oc/octo/Cargo.lock
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/oc/octo/package.nix b/pkgs/by-name/oc/octo/package.nix
old mode 100755
new mode 100644
