From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [17.09] dovecot: fix CVE-2017-15132
Date: Thu, 01 Feb 2018 05:33:06 +0000
Message-ID: <34482.c362163442@nixpkgs.nixlore.dev>
In-Reply-To: <34482@nixpkgs.nixlore.dev>
References: <34482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34482#issuecomment-362163442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34482&attempt_id=none)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8p8wcff8fknsb59m9q9jhl7vfya9vd9r-nixos-test-driver
stripping (with flags -S) in /nix/store/8p8wcff8fknsb59m9q9jhl7vfya9vd9r-nixos-test-driver/lib  /nix/store/8p8wcff8fknsb59m9q9jhl7vfya9vd9r-nixos-test-driver/bin
patching script interpreter paths in /nix/store/8p8wcff8fknsb59m9q9jhl7vfya9vd9r-nixos-test-driver
/nix/store/8p8wcff8fknsb59m9q9jhl7vfya9vd9r-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/b5a764yzqpgx03xyhd4kayipzpy84a6m-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/8p8wcff8fknsb59m9q9jhl7vfya9vd9r-nixos-test-driver...
cannot build derivation '/nix/store/awdsapvmvqrw54b0v2snn46k6avh3nf0-nixos-test-driver-dovecot.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xhhfiqgmxp3bvkr14g0aj6ryfy8hsdqn-vm-test-run-dovecot.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xhhfiqgmxp3bvkr14g0aj6ryfy8hsdqn-vm-test-run-dovecot.drv' failed
```
