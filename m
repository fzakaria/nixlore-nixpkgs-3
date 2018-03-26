From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: 20171011 -> 20180318
Date: Mon, 26 Mar 2018 01:35:45 +0000
Message-ID: <37830.c376022423@nixpkgs.nixlore.dev>
In-Reply-To: <37830@nixpkgs.nixlore.dev>
References: <37830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37830#issuecomment-376022423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37830&attempt_id=0ab62651-5966-4a6b-9284-3f2867d589b7)

Attempted: mbuffer

Partial log (click to expand)
```
/nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 mbuffer.1 /nix/store/sjlbs2k9114xlxalqcz2n0jj90lvik07-mbuffer-20180318/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sjlbs2k9114xlxalqcz2n0jj90lvik07-mbuffer-20180318
shrinking /nix/store/sjlbs2k9114xlxalqcz2n0jj90lvik07-mbuffer-20180318/bin/mbuffer
gzipping man pages under /nix/store/sjlbs2k9114xlxalqcz2n0jj90lvik07-mbuffer-20180318/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sjlbs2k9114xlxalqcz2n0jj90lvik07-mbuffer-20180318/bin
patching script interpreter paths in /nix/store/sjlbs2k9114xlxalqcz2n0jj90lvik07-mbuffer-20180318
checking for references to /build in /nix/store/sjlbs2k9114xlxalqcz2n0jj90lvik07-mbuffer-20180318...
/nix/store/sjlbs2k9114xlxalqcz2n0jj90lvik07-mbuffer-20180318
```
