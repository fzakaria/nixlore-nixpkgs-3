From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-cash: 3.1.6 -> 3.3.1
Date: Mon, 30 Jul 2018 01:35:24 +0000
Message-ID: <43390.c408723121@nixpkgs.nixlore.dev>
In-Reply-To: <43390@nixpkgs.nixlore.dev>
References: <43390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43390#issuecomment-408723121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43390&attempt_id=10d61e34-d03f-4f53-8204-7eac0e6af312)

Attempted: electron-cash

Partial log (click to expand)
```
  File "/nix/store/pyvd05namlbgacai4vr5xcpy5wlhhcb2-python3.6-bootstrapped-pip-18.0/lib/python3.6/site-packages/setuptools/dist.py", line 581, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/pyvd05namlbgacai4vr5xcpy5wlhhcb2-python3.6-bootstrapped-pip-18.0/lib/python3.6/site-packages/setuptools/command/easy_install.py", line 670, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('setuptools-markdown')
builder for '/nix/store/259lk8n561lxni9j6vpiwpcxlhiifdv9-python3.6-rlp-1.0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/xy5cxkqqzsczh8kjx4vvzgl919lb9rmm-python3.6-trezor-0.10.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8240rwwx3qx2h802vqf06l5pncy8vbkd-python3.6-keepkey-4.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8hhk9fqw1258rwkjjnhxr0spagclx7ga-electron-cash-3.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/8hhk9fqw1258rwkjjnhxr0spagclx7ga-electron-cash-3.3.drv' failed
```
