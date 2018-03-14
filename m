From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Wed, 14 Mar 2018 01:53:24 +0000
Message-ID: <36948.c372878172@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-372878172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36948&attempt_id=17689769-dc97-4e7b-b2f4-901e1fa8a930)

Attempted: glibc

Partial log (click to expand)
```
cannot find section .dynamic
moving /nix/store/nwrvymzvv0xp2rslag6crfc018dwwndz-glibc-2.26-131-bin/sbin/* to /nix/store/nwrvymzvv0xp2rslag6crfc018dwwndz-glibc-2.26-131-bin/bin
checking for references to /build in /nix/store/v1qs4k70dbh094ms4qmvjncsnfw5m5b7-glibc-2.26-131-dev...
could not find build ID of /nix/store/bzj1lrd6qghn0bj6i12i4pv3ymsxssga-glibc-2.26-131-static/lib/libieee.a, skipping
could not find build ID of /nix/store/bzj1lrd6qghn0bj6i12i4pv3ymsxssga-glibc-2.26-131-static/lib/libmcheck.a, skipping
checking for references to /build in /nix/store/bzj1lrd6qghn0bj6i12i4pv3ymsxssga-glibc-2.26-131-static...
wrong ELF type
wrong ELF type
checking for references to /build in /nix/store/nsxjns63rfg6dlf10hl213vdk4404wkx-glibc-2.26-131-debug...
/nix/store/jcs0l7vdp162qjixs0i7wdxva303dh59-glibc-2.26-131
```
