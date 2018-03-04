From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desmume: avoid errors with with -fpermissive
Date: Sun, 04 Mar 2018 04:22:19 +0000
Message-ID: <36276.c370200995@nixpkgs.nixlore.dev>
In-Reply-To: <36276@nixpkgs.nixlore.dev>
References: <36276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36276#issuecomment-370200995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36276&attempt_id=34247fb3-ff05-4a18-96fb-c320a5c7f002)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ibfq95ym5gs9mbc1q5hac2glvykxgnc9-desmume-0.9.11
shrinking /nix/store/ibfq95ym5gs9mbc1q5hac2glvykxgnc9-desmume-0.9.11/bin/desmume-cli
shrinking /nix/store/ibfq95ym5gs9mbc1q5hac2glvykxgnc9-desmume-0.9.11/bin/desmume
gzipping man pages under /nix/store/ibfq95ym5gs9mbc1q5hac2glvykxgnc9-desmume-0.9.11/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ibfq95ym5gs9mbc1q5hac2glvykxgnc9-desmume-0.9.11/bin
patching script interpreter paths in /nix/store/ibfq95ym5gs9mbc1q5hac2glvykxgnc9-desmume-0.9.11
checking for references to /build in /nix/store/ibfq95ym5gs9mbc1q5hac2glvykxgnc9-desmume-0.9.11...
/nix/store/ibfq95ym5gs9mbc1q5hac2glvykxgnc9-desmume-0.9.11
```
