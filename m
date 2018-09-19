From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AWS stage-1 xen modprobe errors
Date: Wed, 19 Sep 2018 08:30:27 +0000
Message-ID: <46881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46881
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
[    0.245401] stage-1-init: modprobe: ERROR: could not insert 'xen_blkfront': No such device
[    0.247765] stage-1-init: loading module xen-netfront...
[    0.258296] stage-1-init: modprobe: ERROR: could not insert 'xen_netfront': No such device
[    0.260731] stage-1-init: loading module fuse...
```

The machine works otherwise.

### Steps to reproduce

Use a t3.nano machine as a deployment target.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.5, NixOS, 18.03.git.01f5e79 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46881
