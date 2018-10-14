From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipopt: 3.12.10 -> 3.12.11
Date: Sun, 14 Oct 2018 15:30:14 +0000
Message-ID: <48419.c429635773@nixpkgs.nixlore.dev>
In-Reply-To: <48419@nixpkgs.nixlore.dev>
References: <48419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48419#issuecomment-429635773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48419&attempt_id=80a6c23b-996c-4e6b-8332-7880897ace0f)

Attempted: ipopt

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-ipopt-3.12.11.drv-0/Ipopt-3.12.11'
Run make install-doxydoc to generate and install Doxygen documentation.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-ipopt-3.12.11.drv-0/Ipopt-3.12.11'
make[1]: Leaving directory '/private/tmp/nix-build-ipopt-3.12.11.drv-0/Ipopt-3.12.11'
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sii5xxs6ga5ka7d0vyisazr86zbn5bix-ipopt-3.12.11/lib
patching script interpreter paths in /nix/store/sii5xxs6ga5ka7d0vyisazr86zbn5bix-ipopt-3.12.11
/nix/store/sii5xxs6ga5ka7d0vyisazr86zbn5bix-ipopt-3.12.11
```
