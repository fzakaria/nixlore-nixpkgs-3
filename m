From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Sat, 24 Nov 2018 10:27:38 +0000
Message-ID: <50976.c441357824@nixpkgs.nixlore.dev>
In-Reply-To: <50976@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#issuecomment-441357824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50976&attempt_id=37dbf11a-e1aa-4a4a-a846-d3f377686330)

Attempted: slang

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nsnb7bzw3wf6s114n89zhh3df1lfbdpl-slang-2.3.2-man
gzipping man pages under /nix/store/nsnb7bzw3wf6s114n89zhh3df1lfbdpl-slang-2.3.2-man/share/man/
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nsnb7bzw3wf6s114n89zhh3df1lfbdpl-slang-2.3.2-man
checking for references to /build/ in /nix/store/nsnb7bzw3wf6s114n89zhh3df1lfbdpl-slang-2.3.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/gcr1k3z6frp3i38ijkc6d4wv1zm4z8i1-slang-2.3.2-doc
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gcr1k3z6frp3i38ijkc6d4wv1zm4z8i1-slang-2.3.2-doc
checking for references to /build/ in /nix/store/gcr1k3z6frp3i38ijkc6d4wv1zm4z8i1-slang-2.3.2-doc...
/nix/store/ps8pjb2f365ic63ck721skw6sc5kqry0-slang-2.3.2
```
