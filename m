From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Sat, 13 Oct 2018 06:43:28 +0000
Message-ID: <48228.c429516268@nixpkgs.nixlore.dev>
In-Reply-To: <48228@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#issuecomment-429516268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48228&attempt_id=b6ee1c27-b40a-4f2f-8f8b-f0f0f4580e42)

Attempted: php71

The following builds were skipped because they don't evaluate on x86_64-linux: 72

Partial log (click to expand)
```
/nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23...
moving /nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23/sbin/* to /nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/khkq85lzln6zn2jpcr9q7rdfjy2m5nxb-php-7.1.23-dev
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/khkq85lzln6zn2jpcr9q7rdfjy2m5nxb-php-7.1.23-dev
checking for references to /build in /nix/store/khkq85lzln6zn2jpcr9q7rdfjy2m5nxb-php-7.1.23-dev...
/nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23
```
