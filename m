From: "simonvandel" <simonvandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulseaudio: 8.0 -> 9.0
Date: Sun, 03 Jul 2016 10:51:28 +0000
Message-ID: <16674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16674
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
###### Things done

My minimal testing has been rebuilding my system with the changes and confirming that sound works.
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This also updates webrtc-audio-processing from 0.1 -> 0.3 as mentioned
in [1](https://www.freedesktop.org/wiki/Software/PulseAudio/Notes/9.0/).

Release notes can be seen in [1](https://www.freedesktop.org/wiki/Software/PulseAudio/Notes/9.0/).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16674
base-commit: f56ab9e5e4a31ead55efd9e1d9b55ddf70533908
