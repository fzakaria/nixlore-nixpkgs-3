From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_flatpak:_0.99.3_=E2=86=92_1.0.2?=
Date: Fri, 14 Sep 2018 05:21:11 +0000
Message-ID: <46636.c421234299@nixpkgs.nixlore.dev>
In-Reply-To: <46636@nixpkgs.nixlore.dev>
References: <46636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46636#issuecomment-421234299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46636&attempt_id=30fa41c1-793e-47f7-acca-af8380d0809e)

Attempted: tests.flatpak, tests.xdg-desktop-portal, tests.ostree

Partial log (click to expand)
```
machine# [ 3560.004748] gnome-desktop-testing-runner[958]: Executing: flatpak/test-update-remote-configuration.sh.test
machine# [ 3565.004683] gnome-desktop-testing-runner[958]: Executing: flatpak/test-update-remote-configuration.sh.test
machine# [ 3570.004639] gnome-desktop-testing-runner[958]: Executing: flatpak/test-update-remote-configuration.sh.test
machine# [ 3575.004617] gnome-desktop-testing-runner[958]: Executing: flatpak/test-update-remote-configuration.sh.test
machine# [ 3580.004780] gnome-desktop-testing-runner[958]: Executing: flatpak/test-update-remote-configuration.sh.test
machine# [ 3585.004691] gnome-desktop-testing-runner[958]: Executing: flatpak/test-update-remote-configuration.sh.test
machine# [ 3590.004612] gnome-desktop-testing-runner[958]: Executing: flatpak/test-update-remote-configuration.sh.test
machine# [ 3595.004550] gnome-desktop-testing-runner[958]: Executing: flatpak/test-update-remote-configuration.sh.test
building of '/nix/store/rw86nwnm2j868inm8a795djz505032wg-vm-test-run-flatpak.drv' timed out after 3600 seconds
error: build of '/nix/store/rw86nwnm2j868inm8a795djz505032wg-vm-test-run-flatpak.drv', '/nix/store/wvilgrqs7kzpqf2rjxx3ssxyi994k9ql-vm-test-run-ostree.drv' failed
```
