From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please update nvidiabl package to use madsherlock/nvidiabl fork that adds support for Kernels >= 4.0.0
Date: Mon, 05 Mar 2018 22:30:31 +0000
Message-ID: <36356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36356
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [`nvidiabl`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nvidiabl/default.nix) package points to guillaumezin/nvidiabl that is not maintained any more.

However there is a fork with an up-to-date driver that supports kernels >= 4.0.0 at https://github.com/madsherlock/nvidiabl

Would it be possible to update the nix package to use that repository?

Thanks!

### Steps to reproduce

N/A

## Technical details

```shell
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 17.09.3109.48a76ca6f57 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3109.48a76ca6f57"`
 - channels(user): `"unstable-18.03pre129189.c2fbd472a4e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36356
