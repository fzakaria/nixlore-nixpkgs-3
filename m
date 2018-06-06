From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerstat: 0.02.16 -> 0.02.17
Date: Wed, 06 Jun 2018 05:41:05 +0000
Message-ID: <41531.c394946555@nixpkgs.nixlore.dev>
In-Reply-To: <41531@nixpkgs.nixlore.dev>
References: <41531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41531#issuecomment-394946555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41531&attempt_id=18a20c02-6bdc-4f4c-8731-9bee9ac95561)

Attempted: powerstat

Partial log (click to expand)
```
cp powerstat.8.gz /nix/store/3xifvnxjwvp4sh61p8ab747b17dhdnnw-powerstat-0.02.17/usr/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3xifvnxjwvp4sh61p8ab747b17dhdnnw-powerstat-0.02.17
shrinking /nix/store/3xifvnxjwvp4sh61p8ab747b17dhdnnw-powerstat-0.02.17/bin/powerstat
gzipping man pages under /nix/store/3xifvnxjwvp4sh61p8ab747b17dhdnnw-powerstat-0.02.17/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3xifvnxjwvp4sh61p8ab747b17dhdnnw-powerstat-0.02.17/bin
patching script interpreter paths in /nix/store/3xifvnxjwvp4sh61p8ab747b17dhdnnw-powerstat-0.02.17
checking for references to /build in /nix/store/3xifvnxjwvp4sh61p8ab747b17dhdnnw-powerstat-0.02.17...
/nix/store/3xifvnxjwvp4sh61p8ab747b17dhdnnw-powerstat-0.02.17
```
