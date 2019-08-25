From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to bind mount on certain hard drives
Date: Sun, 25 Aug 2019 22:53:11 +0000
Message-ID: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
This has been reported in two discourse threads:

- https://discourse.nixos.org/t/nixos-install-unable-to-bind-mount/3786
- https://discourse.nixos.org/t/unable-to-nixos-install-from-live-cd/2533/6

The error appears when trying to install NixOS on a hard drive. It appears some hardware issue might be going on, along with maybe a Nix issue:

```
error: while setting up the build environment: unable to bind mount '/mnt/nix/store/85d8y2vybq07al01j7zv518yf3fa9mwq-append-initrd-secrets.drv.chroot': Permission denied
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67465
