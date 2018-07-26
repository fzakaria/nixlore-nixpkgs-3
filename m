From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-connect: Init at 0.89
Date: Thu, 26 Jul 2018 21:06:52 +0000
Message-ID: <43976.c408235446@nixpkgs.nixlore.dev>
In-Reply-To: <43976@nixpkgs.nixlore.dev>
References: <43976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43976#issuecomment-408235446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43976&attempt_id=d7a7b6d2-cc16-4b5c-ac4a-40e12de113a3)

Attempted: sieve-connect

Partial log (click to expand)
```
pod2man -n "sieve-connect" -c '' -d "`cat datefile`" -r "`cat versionfile`" "sieve-connect.pl" >"sieve-connect.1"
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d9q8j61syrlri024k3gs6nyf3yri22f3-sieve-connect-0.89
gzipping man pages under /nix/store/d9q8j61syrlri024k3gs6nyf3yri22f3-sieve-connect-0.89/share/man/
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d9q8j61syrlri024k3gs6nyf3yri22f3-sieve-connect-0.89/bin
patching script interpreter paths in /nix/store/d9q8j61syrlri024k3gs6nyf3yri22f3-sieve-connect-0.89
checking for references to /build in /nix/store/d9q8j61syrlri024k3gs6nyf3yri22f3-sieve-connect-0.89...
/nix/store/d9q8j61syrlri024k3gs6nyf3yri22f3-sieve-connect-0.89
```
