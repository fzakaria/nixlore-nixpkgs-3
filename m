From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Platformio: 3.5.2 -> 3.5.3 and fix for click dependency
Date: Tue, 19 Jun 2018 20:19:08 +0000
Message-ID: <42254.c398531608@nixpkgs.nixlore.dev>
In-Reply-To: <42254@nixpkgs.nixlore.dev>
References: <42254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42254#issuecomment-398531608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42254&attempt_id=f624b452-ebba-475c-94d8-8ec2d47ba002)

Attempted: platformio

Partial log (click to expand)
```
collision between `/nix/store/raplxfhaj9p6ak7bch67yi62dxg88vl8-gcc-7.3.0-lib/lib64/libgcc_s.so' and `/nix/store/d5djbvna6ffvviqnkpy29p0798zprchr-glibc-2.27/lib64/libgcc_s.so'
collision between `/nix/store/raplxfhaj9p6ak7bch67yi62dxg88vl8-gcc-7.3.0-lib/lib/libgcc_s.so.1' and `/nix/store/d5djbvna6ffvviqnkpy29p0798zprchr-glibc-2.27/lib/libgcc_s.so.1'
collision between `/nix/store/raplxfhaj9p6ak7bch67yi62dxg88vl8-gcc-7.3.0-lib/lib/libgcc_s.so' and `/nix/store/d5djbvna6ffvviqnkpy29p0798zprchr-glibc-2.27/lib/libgcc_s.so'
collision between `/nix/store/5cy2prhvl7hdz2k9kkdvjj36kqsbrpyc-shadow-4.5/etc/pam.d' and `/nix/store/pkklh34shifmab9v6syc4hcy8x2iq8wg-platformio-chrootenv-etc/etc/pam.d'
collision between `/nix/store/5cy2prhvl7hdz2k9kkdvjj36kqsbrpyc-shadow-4.5/etc/login.defs' and `/nix/store/pkklh34shifmab9v6syc4hcy8x2iq8wg-platformio-chrootenv-etc/etc/login.defs'
created 1968 symlinks in user environment
building '/nix/store/i568d5q5y8xrbvdvzahv86zqrjwf3sv3-platformio-fhs.drv'...
building '/nix/store/8frklarhivx8p97d3ndxxr9zxs34xqfg-platformio-init.drv'...
building '/nix/store/s4niqjsvvfqbx21dv5kmbf8riqkzjsmk-platformio.drv'...
/nix/store/svzqfmrm2x859kq0bbf0sjqiyy1isjvr-platformio
```
