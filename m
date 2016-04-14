From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "How to install NixOS from Linux" instructions don't work
Date: Thu, 14 Apr 2016 04:08:18 +0000
Message-ID: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce: Just follow the steps listed at https://nixos.org/wiki/How_to_install_NixOS_from_linux

The `chroot . /$INIT` command fails:

```
chroot: failed to run command `/./nix/store/.../init': No such file or directory
```

I tried this on Ubuntu 12.04.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14680
