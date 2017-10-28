From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QEMU has no option to be compiled w/ GTK support
Date: Sat, 28 Oct 2017 12:38:57 +0000
Message-ID: <30889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30889
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When QEMU is launched with the default SDL rendering in a tiling WM setting, its window is stretched without keeping its aspect ratio, which looks terribly unreadable in 2017.

### Steps to reproduce

1. Launch a QEMU VM (possibly created by `nixos-rebuild vm`).
1. Resize its window.
1. Look at the fonts.

## Technical details

* System: 17.03.1844.83706dd49f (Gorilla)
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30889
