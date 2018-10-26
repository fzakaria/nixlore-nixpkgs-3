From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: 1.8.23 -> 1.8.24
Date: Fri, 26 Oct 2018 21:21:42 +0000
Message-ID: <49195.c433547049@nixpkgs.nixlore.dev>
In-Reply-To: <49195@nixpkgs.nixlore.dev>
References: <49195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49195#issuecomment-433547049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49195&attempt_id=858f71e9-a1d5-4f17-9367-7d7a7d854248)

Attempted: pcsclite

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0k66xdh054dn60n56hhihkyzzckp9z4g-pcsclite-1.8.24-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0k66xdh054dn60n56hhihkyzzckp9z4g-pcsclite-1.8.24-doc
checking for references to /build in /nix/store/0k66xdh054dn60n56hhihkyzzckp9z4g-pcsclite-1.8.24-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/2riga1yd5b4y6qa40jp4nl9m0gl18ldg-pcsclite-1.8.24-man
gzipping man pages under /nix/store/2riga1yd5b4y6qa40jp4nl9m0gl18ldg-pcsclite-1.8.24-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2riga1yd5b4y6qa40jp4nl9m0gl18ldg-pcsclite-1.8.24-man
checking for references to /build in /nix/store/2riga1yd5b4y6qa40jp4nl9m0gl18ldg-pcsclite-1.8.24-man...
/nix/store/l09jmfw87c2cj9yn32hvc0al4hqsbggk-pcsclite-1.8.24-bin
```
