From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Wed, 14 Mar 2018 01:31:05 +0000
Message-ID: <36948.c372874449@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-372874449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36948&attempt_id=64498f8a-c641-43af-8250-05c02ea2f47b)

Attempted: glibc

Partial log (click to expand)
```
cannot find section .dynamic
moving /nix/store/8jga76ik7x3wfsg5m2hf9jmbdxczzgsf-glibc-2.26-131-bin/sbin/* to /nix/store/8jga76ik7x3wfsg5m2hf9jmbdxczzgsf-glibc-2.26-131-bin/bin
checking for references to /build in /nix/store/r45ws72pm72hba06dd69gw3w6qhjigzz-glibc-2.26-131-dev...
could not find build ID of /nix/store/0mgm69j09xql4vsb063hlwc31l04kzjj-glibc-2.26-131-static/lib/libmcheck.a, skipping
could not find build ID of /nix/store/0mgm69j09xql4vsb063hlwc31l04kzjj-glibc-2.26-131-static/lib/libieee.a, skipping
checking for references to /build in /nix/store/0mgm69j09xql4vsb063hlwc31l04kzjj-glibc-2.26-131-static...
wrong ELF type
wrong ELF type
checking for references to /build in /nix/store/3gg8dg63z571zzj152rd4h70psbh5qxf-glibc-2.26-131-debug...
/nix/store/0hsa094362ksjmfr8klay9wkj85frd49-glibc-2.26-131
```
