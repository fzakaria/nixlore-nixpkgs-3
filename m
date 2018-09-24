From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carp: init at unstable-2018-09-15
Date: Mon, 24 Sep 2018 13:06:09 +0000
Message-ID: <46770.c423967734@nixpkgs.nixlore.dev>
In-Reply-To: <46770@nixpkgs.nixlore.dev>
References: <46770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46770#issuecomment-423967734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46770&attempt_id=898a5a67-1b20-48c1-8e18-b2932c5e516b)

Attempted: carp

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9cqvgzi7gkjch0nn77a53pcm0hy79kzs-carp-unstable-2018-09-15/lib  /nix/store/9cqvgzi7gkjch0nn77a53pcm0hy79kzs-carp-unstable-2018-09-15/bin
patching script interpreter paths in /nix/store/9cqvgzi7gkjch0nn77a53pcm0hy79kzs-carp-unstable-2018-09-15
checking for references to /build in /nix/store/9cqvgzi7gkjch0nn77a53pcm0hy79kzs-carp-unstable-2018-09-15...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/c2ldm8l4lkgs7wh5y8qnjh4962xmyi8s-carp-unstable-2018-09-15-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c2ldm8l4lkgs7wh5y8qnjh4962xmyi8s-carp-unstable-2018-09-15-doc
checking for references to /build in /nix/store/c2ldm8l4lkgs7wh5y8qnjh4962xmyi8s-carp-unstable-2018-09-15-doc...
/nix/store/9cqvgzi7gkjch0nn77a53pcm0hy79kzs-carp-unstable-2018-09-15
```
