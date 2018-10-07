From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Sun, 07 Oct 2018 20:23:40 +0000
Message-ID: <47408.c427684022@nixpkgs.nixlore.dev>
In-Reply-To: <47408@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#issuecomment-427684022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47408&attempt_id=623c86ac-d662-4793-b370-fd292550e4fa)

Attempted: abi-compliance-checker, abi-dumper, vtable-dumper

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lclwmxwwk498r4mwj2287rkmlwkg706c-abi-compliance-checker-2.3
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lclwmxwwk498r4mwj2287rkmlwkg706c-abi-compliance-checker-2.3/bin
patching script interpreter paths in /nix/store/lclwmxwwk498r4mwj2287rkmlwkg706c-abi-compliance-checker-2.3
/nix/store/lclwmxwwk498r4mwj2287rkmlwkg706c-abi-compliance-checker-2.3/bin/abi-compliance-checker: interpreter directive changed from "/usr/bin/perl" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/lclwmxwwk498r4mwj2287rkmlwkg706c-abi-compliance-checker-2.3...
/nix/store/lclwmxwwk498r4mwj2287rkmlwkg706c-abi-compliance-checker-2.3
/nix/store/03bhlnf8w8wd9f8f2dn2q6mfq5a407hc-abi-dumper-1.1
/nix/store/98hjbmnx78lwgdx30ryr8r5sqibnprp3-vtable-dumper-1.2
```
