From: "sterfield" <sterfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bumping mono to 5.4.1.6 for Emby package
Date: Thu, 23 Aug 2018 22:00:18 +0000
Message-ID: <45516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45516
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Following a discussion on [emby forums](https://emby.media/community/index.php?/topic/61935-cant-download-subtitles-systemiofilenotfoundexception) that I started because I had a bunch of stack trace in current unstable emby, one of the admin has mentioned that the current valid mono version is 5.4.

This PR is just doing that: switching to mono 5.4.

Also, I'm very new to Nixos, still digging in the documentation, but I was able to build this correctly and tested on my personal server, so I assume it's working.

I'll check all the "things to do" mentioned below later to check as much as possible.

Thanks !

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45516
base-commit: 058ab4cdf539167891e797ec2dc98cf5e81bcbc6
