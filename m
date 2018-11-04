From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Sun, 04 Nov 2018 00:55:14 +0000
Message-ID: <36948.c435632931@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-435632931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36948&attempt_id=c248a84d-530f-44c0-9316-15791df96e74)

Attempted: glibc

Partial log (click to expand)
```
checking for references to /build in /nix/store/3713rx0rbs3mjyny61warmd0ain3wmfi-glibc-2.27-bin...
cannot find section .dynamic
cannot find section .dynamic
moving /nix/store/3713rx0rbs3mjyny61warmd0ain3wmfi-glibc-2.27-bin/sbin/* to /nix/store/3713rx0rbs3mjyny61warmd0ain3wmfi-glibc-2.27-bin/bin
checking for references to /build in /nix/store/0p4swxfiga1y4xzb6db9wxbwyxw9dk5k-glibc-2.27-dev...
could not find build ID of /nix/store/5yzm7bdpvlrhfrgcpzlmf465brfxk9dr-glibc-2.27-static/lib/libmcheck.a, skipping
checking for references to /build in /nix/store/5yzm7bdpvlrhfrgcpzlmf465brfxk9dr-glibc-2.27-static...
wrong ELF type
checking for references to /build in /nix/store/yim1ca15is3k2zld4ywci4pl7d6cv7l2-glibc-2.27-debug...
/nix/store/mk5bqc17fvjxif36k13r3nikfl381x4f-glibc-2.27
```
