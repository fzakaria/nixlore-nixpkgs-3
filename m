From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 1.0.0 -> 1.1.0
Date: Thu, 18 Oct 2018 06:10:26 +0000
Message-ID: <48653.c430886847@nixpkgs.nixlore.dev>
In-Reply-To: <48653@nixpkgs.nixlore.dev>
References: <48653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48653#issuecomment-430886847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48653&attempt_id=b482742d-4ea8-40ef-9e24-d8aab32dc11d)

Attempted: why3

Partial log (click to expand)
```
        lib/why3/META /nix/store/nhghgn0dzjc9lpkczdl6vmb8yf64bwgi-why3-1.1.0/lib/ocaml/4.06.1/site-lib//why3
/nix/store/9qpi27nfcv411fs5nhvzhpz5irpx3j5b-coreutils-8.30/bin/mkdir -p /nix/store/nhghgn0dzjc9lpkczdl6vmb8yf64bwgi-why3-1.1.0/lib/ocaml/4.06.1/site-lib//why3
/nix/store/9qpi27nfcv411fs5nhvzhpz5irpx3j5b-coreutils-8.30/bin/install -c -m 644 lib/why3/why3extract.a lib/why3/why3extract.cmx lib/why3/why3extract.cmi lib/why3/why3extract.cmxa lib/why3/why3extract.cmxs \
  /nix/store/nhghgn0dzjc9lpkczdl6vmb8yf64bwgi-why3-1.1.0/lib/ocaml/4.06.1/site-lib//why3
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhghgn0dzjc9lpkczdl6vmb8yf64bwgi-why3-1.1.0/lib  /nix/store/nhghgn0dzjc9lpkczdl6vmb8yf64bwgi-why3-1.1.0/bin
patching script interpreter paths in /nix/store/nhghgn0dzjc9lpkczdl6vmb8yf64bwgi-why3-1.1.0
/nix/store/nhghgn0dzjc9lpkczdl6vmb8yf64bwgi-why3-1.1.0/lib/why3/why3-call-pvs: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/nhghgn0dzjc9lpkczdl6vmb8yf64bwgi-why3-1.1.0
```
