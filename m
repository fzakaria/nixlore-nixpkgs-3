From: "goetzst" <goetzst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] youtube-dl: 2016-12-15 -> 2016-12-20
Date: Wed, 21 Dec 2016 21:11:05 +0000
Message-ID: <21342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21342
X-GitHub-Login: goetzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
youtube-dl update
most notable changes:
* Improve fragment URL construction for DASH media
* Fix codec information extraction for mixed audio/video DASH media
* [vimeo] Add support for DASH formats
* Recognize DASH formats in html5 media entries

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21342
base-commit: 2cfe735d1aa9179561c200486fba285f967ff10b
