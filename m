From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot hotplug memory on NixOS 18.09
Date: Fri, 11 Jan 2019 20:13:00 +0000
Message-ID: <53814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53814
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hotplug for memory is not enabled in the NixOS 18.09 kernel configuration.
See: https://discourse.nixos.org/t/hot-adding-memory/1857
I think it would be very valuable to enable this in the NixOS kernel.

### Steps to reproduce
Attempt to activate hotplugged memory on NixOS in a virtual machine host. Note that you cannot.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.75, NixOS, 18.09.945.9779809e050 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.945.9779809e050"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53814
