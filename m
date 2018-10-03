From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.2.1 -> 2.3.3
Date: Wed, 03 Oct 2018 21:26:39 +0000
Message-ID: <47814.c426809521@nixpkgs.nixlore.dev>
In-Reply-To: <47814@nixpkgs.nixlore.dev>
References: <47814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47814#issuecomment-426809521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47814&attempt_id=c7226811-b369-42ed-aad1-3f7c53d450bd)

Attempted: dovecot

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-dovecot-2.3.3.drv-0/dovecot-2.3.3/doc'
make[1]: Leaving directory '/private/tmp/nix-build-dovecot-2.3.3.drv-0/dovecot-2.3.3/doc'
post-installation fixup
gzipping man pages under /nix/store/w7rbzji21k09vaal8p27ibvp7fvhrf2q-dovecot-2.3.3/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w7rbzji21k09vaal8p27ibvp7fvhrf2q-dovecot-2.3.3/lib  /nix/store/w7rbzji21k09vaal8p27ibvp7fvhrf2q-dovecot-2.3.3/libexec  /nix/store/w7rbzji21k09vaal8p27ibvp7fvhrf2q-dovecot-2.3.3/bin  /nix/store/w7rbzji21k09vaal8p27ibvp7fvhrf2q-dovecot-2.3.3/sbin
patching script interpreter paths in /nix/store/w7rbzji21k09vaal8p27ibvp7fvhrf2q-dovecot-2.3.3
/nix/store/w7rbzji21k09vaal8p27ibvp7fvhrf2q-dovecot-2.3.3/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
moving /nix/store/w7rbzji21k09vaal8p27ibvp7fvhrf2q-dovecot-2.3.3/sbin/* to /nix/store/w7rbzji21k09vaal8p27ibvp7fvhrf2q-dovecot-2.3.3/bin
/nix/store/w7rbzji21k09vaal8p27ibvp7fvhrf2q-dovecot-2.3.3
```
