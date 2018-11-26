From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Mon, 26 Nov 2018 09:48:02 +0000
Message-ID: <50976.c441578504@nixpkgs.nixlore.dev>
In-Reply-To: <50976@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#issuecomment-441578504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50976&attempt_id=b7177016-322f-4425-9c15-53526a0e9ef9)

Attempted: slang

Partial log (click to expand)
```
checking for references to /build/ in /nix/store/m8lnslsq45zaip9mxal2j8p2h9dmxz5j-slang-2.3.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/nsnb7bzw3wf6s114n89zhh3df1lfbdpl-slang-2.3.2-man
gzipping man pages under /nix/store/nsnb7bzw3wf6s114n89zhh3df1lfbdpl-slang-2.3.2-man/share/man/
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nsnb7bzw3wf6s114n89zhh3df1lfbdpl-slang-2.3.2-man
checking for references to /build/ in /nix/store/nsnb7bzw3wf6s114n89zhh3df1lfbdpl-slang-2.3.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/gcr1k3z6frp3i38ijkc6d4wv1zm4z8i1-slang-2.3.2-doc
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gcr1k3z6frp3i38ijkc6d4wv1zm4z8i1-slang-2.3.2-doc
checking for references to /build/ in /nix/store/gcr1k3z6frp3i38ijkc6d4wv1zm4z8i1-slang-2.3.2-doc...
```
