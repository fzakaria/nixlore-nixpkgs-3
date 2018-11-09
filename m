From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libestr: 0.1.10 -> 0.1.11
Date: Fri, 09 Nov 2018 22:02:21 +0000
Message-ID: <50074.c437508854@nixpkgs.nixlore.dev>
In-Reply-To: <50074@nixpkgs.nixlore.dev>
References: <50074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50074#issuecomment-437508854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50074&attempt_id=f0657a01-9634-49f4-abef-55a2f5700f00)

Attempted: libestr

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/77dz0b5x6hnahbs0pppcl28dqvqxpw72-libestr-0.1.11/lib/pkgconfig'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 libestr.pc '/nix/store/77dz0b5x6hnahbs0pppcl28dqvqxpw72-libestr-0.1.11/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libestr-0.1.11.drv-0/libestr-0.1.11'
make[1]: Leaving directory '/private/tmp/nix-build-libestr-0.1.11.drv-0/libestr-0.1.11'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/77dz0b5x6hnahbs0pppcl28dqvqxpw72-libestr-0.1.11/lib
patching script interpreter paths in /nix/store/77dz0b5x6hnahbs0pppcl28dqvqxpw72-libestr-0.1.11
/nix/store/77dz0b5x6hnahbs0pppcl28dqvqxpw72-libestr-0.1.11
```
