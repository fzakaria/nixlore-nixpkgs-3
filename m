From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aurelia: Game launch doesn't work
Date: Thu, 31 Dec 2026 05:57:07 +0000
Message-ID: <609712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609712
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When launching a (Windows) game via e.g. `aurelia play 3257000` (default config + login) the game doesn't launch. Instead, Aurelia immediately prints "Finished playing ..."

### Steps to reproduce

1. Install Aurelia via Nixpkgs
2. `aurelia login`
3. Play a game `aurelia play 3257000`

### Minimal reproducer

```nix

```

### Expected behaviour

Should launch the game.

Tested with `steam-run` and the GitHub actions executable from Aurelia (works in that case); this is definitely an issue with the Nix package.

### Screenshots

_No response_

### Relevant log output

```console
Launching SCP: Containment Breach 2 ...
Platform: Windows via Proton (experimental)
Running in Steam Linux Runtime 4.0
Finished playing SCP: Containment Breach 2.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.71, NixOS, 27.05 (Axolotl), 27.05.20261229.0a961f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/qkfbdr2l8wv2cany6ncb17s4vm8dmrc2-plasma-workspace-6.8.4/etc/xdg/nix/nix.conf:/nix/store/8jr9yn4fcxd8ryfp62q3h4y0g306pqa9-baloo-6.33.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/j155ccksczhhi882d51n3gyn73y5f1y5-lix-2.95.4/share`
 - nixpkgs: `/nix/store/y1i1qswbwckjpm8a9arigaj83w1d8v10-source`

### Notify maintainers

@keenanweaver

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609712
