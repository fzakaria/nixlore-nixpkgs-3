From: "allowthere" <allowthere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernal panics when virtualbox installed
Date: Tue, 22 Jan 2019 04:34:31 +0000
Message-ID: <54450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54450
X-GitHub-Login: allowthere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Kernel panics before step 2 of boot

### Steps to reproduce

When I add `virtualisation.virtualbox.host.enable=true` to my /etc/nixos/configuration.nix, I have a kernel panic on boot.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 18.09.1974.50f41ea2fcf (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1974.50f41ea2fcf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54450
