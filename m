From: "Berna-L" <Berna-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: iosevka 34.9.2
Date: Fri, 25 Dec 2026 13:16:12 +0000
Message-ID: <607212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607212
X-GitHub-Login: Berna-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable

### Steps to reproduce

Try installing iosevka using the current nixpkgs unstable.

Or

```shell
nix shell nixpkgs/nixos-unstable#iosevka
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358168676

### Relevant log output

```console
npm error code EUNKNOWNCONFIG
npm error Unknown cli flag:
npm error   - --targets
npm error Run `npm help config` for supported options.
npm error Log files were not written due to an error writing to the directory: /nix/store/rpf77gzv84ywzs4dq7c8wqcpnqacqp2r-Iosevka-34.9.2-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/bernardo/.config/nix/nix.conf:/home/bernardo/.config/kdedefaults/nix/nix.conf:/nix/store/n5lr66xc5w3ais2am5a9a1a0qv3rh45f-plasma-workspace-6.8.4/etc/xdg/nix/nix.conf:/nix/store/8an9kps7xsma4ap12ff8q78dyrggn6df-baloo-6.33.0/etc/xdg/nix/nix.conf:/home/bernardo/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/bernardo/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/bernardo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/bernardo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bernardo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4vlpgf4mjhy2jgm9fpw0pjx513glcvvi-lix-2.95.4/share`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@lunik1

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607212
