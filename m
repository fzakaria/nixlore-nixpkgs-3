From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.6 -> 1.1.7
Date: Sun, 12 Aug 2018 18:30:51 +0000
Message-ID: <44933.c412362556@nixpkgs.nixlore.dev>
In-Reply-To: <44933@nixpkgs.nixlore.dev>
References: <44933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44933#issuecomment-412362556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44933&attempt_id=633a167b-b04b-4f52-ae9c-b800e5e4bf29)

Attempted: borgbackup

Partial log (click to expand)
```
Build finished. The manual pages are in _build/man.
make: Leaving directory '/private/tmp/nix-build-borgbackup-1.1.7.drv-0/borgbackup-1.1.7/docs'
post-installation fixup
gzipping man pages under /nix/store/8wkxpqxc4f31f22iq8rfmhmfgxwi6sgc-borgbackup-1.1.7/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8wkxpqxc4f31f22iq8rfmhmfgxwi6sgc-borgbackup-1.1.7/lib  /nix/store/8wkxpqxc4f31f22iq8rfmhmfgxwi6sgc-borgbackup-1.1.7/bin
patching script interpreter paths in /nix/store/8wkxpqxc4f31f22iq8rfmhmfgxwi6sgc-borgbackup-1.1.7
wrapping `/nix/store/8wkxpqxc4f31f22iq8rfmhmfgxwi6sgc-borgbackup-1.1.7/bin/borg'...
wrapping `/nix/store/8wkxpqxc4f31f22iq8rfmhmfgxwi6sgc-borgbackup-1.1.7/bin/borgfs'...
/nix/store/8wkxpqxc4f31f22iq8rfmhmfgxwi6sgc-borgbackup-1.1.7
```
