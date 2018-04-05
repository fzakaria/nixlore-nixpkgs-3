From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apg: Darwin support
Date: Thu, 05 Apr 2018 17:06:55 +0000
Message-ID: <38466.c379007369@nixpkgs.nixlore.dev>
In-Reply-To: <38466@nixpkgs.nixlore.dev>
References: <38466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38466#issuecomment-379007369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38466&attempt_id=0e9cf905-9247-4adc-a90f-2393b5f7a521)

Attempted: apg

Partial log (click to expand)
```
moving /nix/store/0w7di4ph0gn7y74i4wqycqpkgs9gmgaq-apg-2.3.0b/man to /nix/store/0w7di4ph0gn7y74i4wqycqpkgs9gmgaq-apg-2.3.0b/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/0w7di4ph0gn7y74i4wqycqpkgs9gmgaq-apg-2.3.0b
shrinking /nix/store/0w7di4ph0gn7y74i4wqycqpkgs9gmgaq-apg-2.3.0b/bin/apgbfm
shrinking /nix/store/0w7di4ph0gn7y74i4wqycqpkgs9gmgaq-apg-2.3.0b/bin/apg
gzipping man pages under /nix/store/0w7di4ph0gn7y74i4wqycqpkgs9gmgaq-apg-2.3.0b/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0w7di4ph0gn7y74i4wqycqpkgs9gmgaq-apg-2.3.0b/bin
patching script interpreter paths in /nix/store/0w7di4ph0gn7y74i4wqycqpkgs9gmgaq-apg-2.3.0b
checking for references to /tmp/nix-build-apg-2.3.0b.drv-0 in /nix/store/0w7di4ph0gn7y74i4wqycqpkgs9gmgaq-apg-2.3.0b...
/nix/store/0w7di4ph0gn7y74i4wqycqpkgs9gmgaq-apg-2.3.0b
```
