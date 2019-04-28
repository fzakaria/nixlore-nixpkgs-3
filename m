From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox source and extension pack download site down
Date: Sun, 28 Apr 2019 01:18:59 +0000
Message-ID: <60350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60350
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The virtualbox download site is apparently down:

https://forums.virtualbox.org/viewtopic.php?f=1&t=92880

As a workaround, you can use an `http` URL instead of `https`.  For instance, to download the extension pack from 19.03, normally you'd use the following URL:

```console
$ nix-prefetch-url https://download.virtualbox.org/virtualbox/5.2.26/Oracle_VM_VirtualBox_Extension_Pack-5.2.26.vbox-extpack
```

Instead, you can use the following URL:

```console
$ nix-prefetch-url http://download.virtualbox.org/virtualbox/5.2.26/Oracle_VM_VirtualBox_Extension_Pack-5.2.26.vbox-extpack
```

### Steps to reproduce

Hopefully this will be fixed on Monday when people at Oracle come back to work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60350
