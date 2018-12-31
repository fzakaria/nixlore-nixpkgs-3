From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: 7.3 -> 7.4
Date: Mon, 31 Dec 2018 18:19:38 +0000
Message-ID: <53057.c450676994@nixpkgs.nixlore.dev>
In-Reply-To: <53057@nixpkgs.nixlore.dev>
References: <53057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53057#issuecomment-450676994
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, the `hydra` machine on hydra.nixos.org got a hash error, twice in a row:
```
fixed-output derivation produced path '/nix/store/zgx1sjrjlkw182ria8hl19zvc48v7hq9-gcc-7.4.0.tar.xz' with sha256 hash '1v73c16n8k2zig4rsnrh2shnknn7yxfwma5bqrb8lfbs3hiyqjv8' instead of the expected hash '0lgy170b0pp60j9cczqkmaqyjjb584vfamj4c30swd7k0j6y5pgd'
```
on the third attempt my `t4a` machine got the job and succeeded (in a rather different physical location).  Perhaps some mirror is bad and thus some locations consistently get a bad result.
