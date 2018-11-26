From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rpy2: various fixes
Date: Mon, 26 Nov 2018 21:57:09 +0000
Message-ID: <51084.c441814276@nixpkgs.nixlore.dev>
In-Reply-To: <51084@nixpkgs.nixlore.dev>
References: <51084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51084#issuecomment-441814276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51084&attempt_id=3fb316a4-30e1-4d82-97ac-c7f731549ec7)

Attempted: python2.pkgs.rpy2, python3.pkgs.rpy2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kikk68kg9qixwd9xwnchb5jf19r4lq75-python3.7-rpy2-2.9.4
shrinking /nix/store/kikk68kg9qixwd9xwnchb5jf19r4lq75-python3.7-rpy2-2.9.4/lib/python3.7/site-packages/rpy2/rinterface/_rinterface.cpython-37m-x86_64-linux-gnu.so
shrinking /nix/store/kikk68kg9qixwd9xwnchb5jf19r4lq75-python3.7-rpy2-2.9.4/lib/python3.7/site-packages/rpy2/rinterface/_rpy_device.cpython-37m-x86_64-linux-gnu.so
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kikk68kg9qixwd9xwnchb5jf19r4lq75-python3.7-rpy2-2.9.4/lib
patching script interpreter paths in /nix/store/kikk68kg9qixwd9xwnchb5jf19r4lq75-python3.7-rpy2-2.9.4
checking for references to /build in /nix/store/kikk68kg9qixwd9xwnchb5jf19r4lq75-python3.7-rpy2-2.9.4...
/nix/store/br5f8jg9lrb75i9iczmibnbfp1r95php-python2.7-rpy2-2.8.6
/nix/store/kikk68kg9qixwd9xwnchb5jf19r4lq75-python3.7-rpy2-2.9.4
```
