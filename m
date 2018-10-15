From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktags: remove dontCheck
Date: Mon, 15 Oct 2018 16:11:22 +0000
Message-ID: <47111.c429916541@nixpkgs.nixlore.dev>
In-Reply-To: <47111@nixpkgs.nixlore.dev>
References: <47111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47111#issuecomment-429916541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47111&attempt_id=10653403-ee4a-48cb-bd6a-0ee8a4d885a6)

Attempted: haskellPackages.hasktags

Partial log (click to expand)
```
Warning: The directory
/nix/store/3qmdslrs6anbxvvzs5dkqs94p0kmsk06-hasktags-0.71.2/bin is not in the
system search path.
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3qmdslrs6anbxvvzs5dkqs94p0kmsk06-hasktags-0.71.2/lib  /nix/store/3qmdslrs6anbxvvzs5dkqs94p0kmsk06-hasktags-0.71.2/bin
patching script interpreter paths in /nix/store/3qmdslrs6anbxvvzs5dkqs94p0kmsk06-hasktags-0.71.2
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/m2w0gp5ins7vqixd01m774xh40h7pa2b-hasktags-0.71.2-doc
/nix/store/3qmdslrs6anbxvvzs5dkqs94p0kmsk06-hasktags-0.71.2
```
