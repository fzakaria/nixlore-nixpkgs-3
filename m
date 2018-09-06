From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.7 -> 4.9.8
Date: Thu, 06 Sep 2018 17:58:50 +0000
Message-ID: <46175.c419186562@nixpkgs.nixlore.dev>
In-Reply-To: <46175@nixpkgs.nixlore.dev>
References: <46175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46175#issuecomment-419186562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46175&attempt_id=051a8edf-2a2c-40df-92f9-775b6085791a)

Attempted: uftp

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qnwwc72d23jr8915ywcf812s44czqzn8-uftp-4.9.8/bin
patching script interpreter paths in /nix/store/qnwwc72d23jr8915ywcf812s44czqzn8-uftp-4.9.8
checking for references to /build in /nix/store/qnwwc72d23jr8915ywcf812s44czqzn8-uftp-4.9.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/w24hpall52izy60w51ijnln2k95mlhzn-uftp-4.9.8-man
gzipping man pages under /nix/store/w24hpall52izy60w51ijnln2k95mlhzn-uftp-4.9.8-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w24hpall52izy60w51ijnln2k95mlhzn-uftp-4.9.8-man
checking for references to /build in /nix/store/w24hpall52izy60w51ijnln2k95mlhzn-uftp-4.9.8-man...
/nix/store/qnwwc72d23jr8915ywcf812s44czqzn8-uftp-4.9.8
```
