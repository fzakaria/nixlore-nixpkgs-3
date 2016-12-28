From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHC add man pages
Date: Wed, 28 Dec 2016 12:29:27 +0000
Message-ID: <21434.c269470728@nixpkgs.nixlore.dev>
In-Reply-To: <21434@nixpkgs.nixlore.dev>
References: <21434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21434#issuecomment-269470728
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8.0.2 has no man page either:

~~~
$ nix-build --no-out-link "<nixpkgs>" -A haskell.compiler.ghc802
/nix/store/b63hrp0sanr0wrddg7kvmvzxsa272lq1-ghc-8.0.1.20161213
$ tree /nix/store/b63hrp0sanr0wrddg7kvmvzxsa272lq1-ghc-8.0.1.20161213/share/
/nix/store/b63hrp0sanr0wrddg7kvmvzxsa272lq1-ghc-8.0.1.20161213/share/
└── bash-completion
    └── completions
        └── ghc
~~~

Am I missing something?
