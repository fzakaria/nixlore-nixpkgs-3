From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build several i686 packages on Hydra
Date: Mon, 16 Oct 2017 00:08:45 +0000
Message-ID: <30455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30455
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Several packages (drivers) can take advantage of being built on Hydra for i686 architecture because their architecture needs to match running binary (i.e. i686 driver is required for i686 program).

Examples are: `vaapiIntel` `libvdpau-va-gl` `beignet`

How can I make those build on Hydra given that by default we don't build i686 now? I feel something in `pkgs/top-level/release.nix` needs to be changed but not sure what.

* Nixpkgs version: 3fe7cddc304abb86e61a750a4f807270c7ca7825

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30455
