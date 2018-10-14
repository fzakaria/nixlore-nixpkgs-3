From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.258 -> 0.10.304
Date: Sun, 14 Oct 2018 15:16:07 +0000
Message-ID: <48417.c429634639@nixpkgs.nixlore.dev>
In-Reply-To: <48417@nixpkgs.nixlore.dev>
References: <48417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48417#issuecomment-429634639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48417&attempt_id=edc15bc0-4858-4a62-b0e1-70613ecb9e49)

Attempted: jackett

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0zka991nglhnz68azsmdrhlvraiyv03k-jackett-0.10.304/bin
patching script interpreter paths in /nix/store/0zka991nglhnz68azsmdrhlvraiyv03k-jackett-0.10.304
/nix/store/0zka991nglhnz68azsmdrhlvraiyv03k-jackett-0.10.304/share/jackett-0.10.304/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/bash"
/nix/store/0zka991nglhnz68azsmdrhlvraiyv03k-jackett-0.10.304
```
