From: "operator-name" <operator-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: monero-gui fails to build
Date: Mon, 09 Mar 2020 15:11:39 +0000
Message-ID: <82154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82154
X-GitHub-Login: operator-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
monero-gui fails to build, it was part of my `/etc/nixos/configuration.nix`. 
I am on nixos-unstable.

**To Reproduce**
Steps to reproduce the behavior:
1. `$ nix-shell -p monero-gui`

```bash
*snip*
collect2: error: ld returned 1 exit status
make: *** [Makefile:592: release/bin/monero-wallet-gui] Error 1
builder for '/nix/store/ybafz6gxvc7gvqsx60xm4hnkhbkxj7cg-monero-gui-0.15.0.1.drv' failed with exit code 2
error: build of '/nix/store/ybafz6gxvc7gvqsx60xm4hnkhbkxj7cg-monero-gui-0.15.0.1.drv' failed
```

**Expected behavior**
Build success.

**Metadata**
```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.17, NixOS, 20.09pre215947.82b54d49066 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(operator-name): `""`
 - channels(root): `"nixos-20.09pre215947.82b54d49066"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82154
