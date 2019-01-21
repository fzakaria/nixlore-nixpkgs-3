From: "NOBLES5E" <NOBLES5E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: conda-shell: ping: socket: Operation not permitted
Date: Mon, 21 Jan 2019 04:36:44 +0000
Message-ID: <54401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54401
X-GitHub-Login: NOBLES5E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In `conda-shell`, `ping` gives `ping: socket: Operation not permitted` error.

### Steps to reproduce

```
nix-env --install conda-shell
conda-shell-4.3.31
> ping 1.1.1.1
ping: socket: Operation not permitted
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.15, NixOS, 19.03pre166449.be445a9074f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre166449.be445a9074f"`
 - channels(alice): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54401
