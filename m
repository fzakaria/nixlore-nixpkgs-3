From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_pigeonhole: 0.5.2 -> 0.5.3
Date: Wed, 03 Oct 2018 21:56:45 +0000
Message-ID: <47820.c426817509@nixpkgs.nixlore.dev>
In-Reply-To: <47820@nixpkgs.nixlore.dev>
References: <47820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47820#issuecomment-426817509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47820&attempt_id=dcf5ffa6-f3d4-4247-a5f4-549edfc9fd85)

Attempted: dovecot_pigeonhole

Partial log (click to expand)
```
make[3]: Entering directory '/private/tmp/nix-build-dovecot-pigeonhole-0.5.3.drv-0/dovecot-2.3-pigeonhole-0.5.3/doc'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Leaving directory '/private/tmp/nix-build-dovecot-pigeonhole-0.5.3.drv-0/dovecot-2.3-pigeonhole-0.5.3/doc'
make[2]: Leaving directory '/private/tmp/nix-build-dovecot-pigeonhole-0.5.3.drv-0/dovecot-2.3-pigeonhole-0.5.3/doc'
make[1]: Leaving directory '/private/tmp/nix-build-dovecot-pigeonhole-0.5.3.drv-0/dovecot-2.3-pigeonhole-0.5.3/doc'
post-installation fixup
gzipping man pages under /nix/store/jiiabbp4lhdf4wxl5fi6is29v1bp6yg7-dovecot-pigeonhole-0.5.3/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jiiabbp4lhdf4wxl5fi6is29v1bp6yg7-dovecot-pigeonhole-0.5.3/lib  /nix/store/jiiabbp4lhdf4wxl5fi6is29v1bp6yg7-dovecot-pigeonhole-0.5.3/libexec  /nix/store/jiiabbp4lhdf4wxl5fi6is29v1bp6yg7-dovecot-pigeonhole-0.5.3/bin
patching script interpreter paths in /nix/store/jiiabbp4lhdf4wxl5fi6is29v1bp6yg7-dovecot-pigeonhole-0.5.3
```
