From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.5.0 -> 1.5.1
Date: Tue, 20 Nov 2018 20:38:50 +0000
Message-ID: <50715.c440421373@nixpkgs.nixlore.dev>
In-Reply-To: <50715@nixpkgs.nixlore.dev>
References: <50715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50715#issuecomment-440421373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50715&attempt_id=7e36e546-cdd7-46e3-83e0-4489be24a125)

Attempted: feh

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0ydp8hs0gm2lc2zwwdkcd1skb81r3wjx-feh-3.0-man
gzipping man pages under /nix/store/0ydp8hs0gm2lc2zwwdkcd1skb81r3wjx-feh-3.0-man/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0ydp8hs0gm2lc2zwwdkcd1skb81r3wjx-feh-3.0-man
checking for references to /build/ in /nix/store/0ydp8hs0gm2lc2zwwdkcd1skb81r3wjx-feh-3.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/xidcvzvhnlb8cv6w1mk5146jsrlhac6l-feh-3.0-doc
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xidcvzvhnlb8cv6w1mk5146jsrlhac6l-feh-3.0-doc
checking for references to /build/ in /nix/store/xidcvzvhnlb8cv6w1mk5146jsrlhac6l-feh-3.0-doc...
/nix/store/d72iwi1rm6b6k7bj1jb40rf1ifh4h9qw-feh-3.0
```
