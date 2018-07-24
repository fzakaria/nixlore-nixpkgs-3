From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-connect: Init at 0.89
Date: Tue, 24 Jul 2018 14:45:03 +0000
Message-ID: <43976.c407432883@nixpkgs.nixlore.dev>
In-Reply-To: <43976@nixpkgs.nixlore.dev>
References: <43976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43976#issuecomment-407432883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43976&attempt_id=bb7b7a4c-2926-4a69-aaf4-a6db1f00c935)

Attempted: sieve-connect

Partial log (click to expand)
```
chmod +x "sieve-connect"
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hvk6v1w6zg8p5f4rpma28nhs2335w3k7-sieve-connect-0.89
gzipping man pages under /nix/store/hvk6v1w6zg8p5f4rpma28nhs2335w3k7-sieve-connect-0.89/share/man/
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hvk6v1w6zg8p5f4rpma28nhs2335w3k7-sieve-connect-0.89/bin
patching script interpreter paths in /nix/store/hvk6v1w6zg8p5f4rpma28nhs2335w3k7-sieve-connect-0.89
checking for references to /build in /nix/store/hvk6v1w6zg8p5f4rpma28nhs2335w3k7-sieve-connect-0.89...
/nix/store/hvk6v1w6zg8p5f4rpma28nhs2335w3k7-sieve-connect-0.89
```
