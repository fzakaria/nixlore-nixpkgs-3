From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Out of memory
Date: Sun, 29 Nov 2015 03:23:55 +0000
Message-ID: <11331.c160363107@nixpkgs.nixlore.dev>
In-Reply-To: <11331@nixpkgs.nixlore.dev>
References: <11331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11331#issuecomment-160363107
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During GHC compilation I have:

```
root@hackbook> ls /tmp
nix-build-gcc-4.8.5.drv-0  nix-build-gfortran-4.9.3.drv-0  nix-build-llvm-3.6.2.drv-0
nix-build-gcc-4.9.3.drv-0  nix-build-ghc-7.8.4.drv-0       nixos-rebuild.uW8Mbh
nix-build-gcc-4.9.3.drv-1  nix-build-linux-4.1.12.drv-0    systemd-private-983af52b30ce4c77a98488775ec589c6-rtkit-daemon.service-lx0gOH
```

It's all the build dependencies **o_O** (?) and it eat a lot of RAM!!!
