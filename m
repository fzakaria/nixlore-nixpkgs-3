From: "rexim" <rexim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tzdata: 2016e -> 2016f
Date: Mon, 08 Aug 2016 18:00:14 +0000
Message-ID: <17600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17600
X-GitHub-Login: rexim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I live in Novosibirsk, Russia. And recently our government switched Asia/Novosibirsk from +06 to +07. And this is available only in tzdata 2016f: http://mm.icann.org/pipermail/tz-announce/2016-July/000040.html
###### Things done

Not sure about those things below though. Don't know how to properly execute them. Probably need some help here. I just updated the version and hashes which I've got through `nix-prefetch-url` command. Is that good?
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17600
base-commit: e6427411248e8ee0bb0eb361663da8c86f7dfdaa
