From: "compilersEllie" <compilersEllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: python35Packages.i3ipc
Date: Sun, 11 Feb 2018 03:38:35 +0000
Message-ID: <34828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34828
X-GitHub-Login: compilersEllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

i3ipc python package exists in pypy but not in nixpackages.
It would be great if we could use it.

Link for reference: https://pypi.python.org/pypi/i3ipc

### Steps to reproduce
```
    nix-shell -p python35.i3ipc --run "python3 -c 'import i3ipc'"
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.2955.76614894f34 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(cypher): `""`
 - channels(root): `"nixos-17.09.2955.76614894f34"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

Thanks.

I'm probably up for writing the nix package definition if someone can point me in the right direction,

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34828
