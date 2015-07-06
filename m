From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild build-vm-with-bootloader fails
Date: Mon, 06 Jul 2015 16:02:32 +0000
Message-ID: <8666.c118909947@nixpkgs.nixlore.dev>
In-Reply-To: <8666@nixpkgs.nixlore.dev>
References: <8666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8666#issuecomment-118909947
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ sudo nixos-rebuild build-vm-with-bootloader -j 1
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/51v99i0a8ci7cwpymrkbpya0xfw3qcbj-nixos-boot-disk.drv
  /nix/store/h1a9n5hdz345iz90l5rwc25mi660v3sz-run-nixos-vm.drv
  /nix/store/dwsjgsslsyzbijy56wlm3cv5lykxwfai-nixos-vm.drv
building path(s) ‘/nix/store/dkm4fz9j8xfw2lvapirxwpggmqdyjxyv-nixos-boot-disk’
Formatting '/nix/store/dkm4fz9j8xfw2lvapirxwpggmqdyjxyv-nixos-boot-disk/disk.img', fmt=qcow2 size=41943040 encryption=off cluster_size=65536 lazy_refcounts=off 
QEMU 2.2.1 monitor - type 'help' for more information
(qemu) char device redirected to /dev/pts/0 (label serial0)
builder for ‘/nix/store/51v99i0a8ci7cwpymrkbpya0xfw3qcbj-nixos-boot-disk.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/h1a9n5hdz345iz90l5rwc25mi660v3sz-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dwsjgsslsyzbijy56wlm3cv5lykxwfai-nixos-vm.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/dwsjgsslsyzbijy56wlm3cv5lykxwfai-nixos-vm.drv’ failed
```
