From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.7 -> 4.9.8
Date: Thu, 06 Sep 2018 17:59:29 +0000
Message-ID: <46175.c419186767@nixpkgs.nixlore.dev>
In-Reply-To: <46175@nixpkgs.nixlore.dev>
References: <46175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46175#issuecomment-419186767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46175&attempt_id=1fd56863-741d-4e27-90ab-75ebd9bcfef8)

Attempted: uftp

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lcp21d26i3kpxywz3z81gvqq7ng52qv1-uftp-4.9.8/bin
patching script interpreter paths in /nix/store/lcp21d26i3kpxywz3z81gvqq7ng52qv1-uftp-4.9.8
checking for references to /build in /nix/store/lcp21d26i3kpxywz3z81gvqq7ng52qv1-uftp-4.9.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/c1slcw7xqbzfggdwwn4lwdwd9w9xwsz1-uftp-4.9.8-man
gzipping man pages under /nix/store/c1slcw7xqbzfggdwwn4lwdwd9w9xwsz1-uftp-4.9.8-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c1slcw7xqbzfggdwwn4lwdwd9w9xwsz1-uftp-4.9.8-man
checking for references to /build in /nix/store/c1slcw7xqbzfggdwwn4lwdwd9w9xwsz1-uftp-4.9.8-man...
/nix/store/lcp21d26i3kpxywz3z81gvqq7ng52qv1-uftp-4.9.8
```
