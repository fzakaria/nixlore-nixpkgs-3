From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.7.2 -> 6.7.4
Date: Tue, 16 Oct 2018 05:52:55 +0000
Message-ID: <48518.c430109897@nixpkgs.nixlore.dev>
In-Reply-To: <48518@nixpkgs.nixlore.dev>
References: <48518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48518#issuecomment-430109897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48518&attempt_id=4feb4076-3955-4d3b-8099-7e03114a2ff9)

Attempted: frostwire-bin

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lxpc3g8f43xljhni7dhbnxhjbi3708aq-frostwire-6.7.4/bin
patching script interpreter paths in /nix/store/lxpc3g8f43xljhni7dhbnxhjbi3708aq-frostwire-6.7.4
/nix/store/lxpc3g8f43xljhni7dhbnxhjbi3708aq-frostwire-6.7.4/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/bash"
/nix/store/lxpc3g8f43xljhni7dhbnxhjbi3708aq-frostwire-6.7.4
```
