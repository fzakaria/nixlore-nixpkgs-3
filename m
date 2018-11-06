From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin: don't include cf-private in framework dependencies
Date: Tue, 06 Nov 2018 19:25:06 +0000
Message-ID: <49768.c436377126@nixpkgs.nixlore.dev>
In-Reply-To: <49768@nixpkgs.nixlore.dev>
References: <49768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49768#issuecomment-436377126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49768&attempt_id=1088ca0a-3712-4144-b3d9-e6058f088d9a)

Attempted: SDL, SDL2, atomicparsley, emacs, vim, xorg.xorgserver

The following builds were skipped because they don't evaluate on aarch64-linux: contacts, pinentry_mac, quartz-wm, xquartz

Partial log (click to expand)
```
shrinking /nix/store/nc277chky7jm7wajmns0b5s4g3vvl5lz-emacs-26.1/bin/.ctags-wrapped
shrinking /nix/store/nc277chky7jm7wajmns0b5s4g3vvl5lz-emacs-26.1/bin/.emacsclient-wrapped
shrinking /nix/store/nc277chky7jm7wajmns0b5s4g3vvl5lz-emacs-26.1/bin/.ebrowse-wrapped
shrinking /nix/store/nc277chky7jm7wajmns0b5s4g3vvl5lz-emacs-26.1/bin/.emacs-26.1-wrapped
gzipping man pages under /nix/store/nc277chky7jm7wajmns0b5s4g3vvl5lz-emacs-26.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nc277chky7jm7wajmns0b5s4g3vvl5lz-emacs-26.1/lib  /nix/store/nc277chky7jm7wajmns0b5s4g3vvl5lz-emacs-26.1/libexec  /nix/store/nc277chky7jm7wajmns0b5s4g3vvl5lz-emacs-26.1/bin
patching script interpreter paths in /nix/store/nc277chky7jm7wajmns0b5s4g3vvl5lz-emacs-26.1
/nix/store/nc277chky7jm7wajmns0b5s4g3vvl5lz-emacs-26.1/libexec/emacs/26.1/aarch64-unknown-linux-gnu/.rcs2log-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nc277chky7jm7wajmns0b5s4g3vvl5lz-emacs-26.1...
```
