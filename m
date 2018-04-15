From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.4 -> 1.9.5
Date: Sun, 15 Apr 2018 06:30:16 +0000
Message-ID: <38955.c381383630@nixpkgs.nixlore.dev>
In-Reply-To: <38955@nixpkgs.nixlore.dev>
References: <38955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38955#issuecomment-381383630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38955&attempt_id=73db7af2-daca-4ea7-9324-6ac975ccad37)

Attempted: mutt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/7l2xn0y8y5f9z7di5qqhs56jhnps1gm0-mutt-1.9.5/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7l2xn0y8y5f9z7di5qqhs56jhnps1gm0-mutt-1.9.5/bin
patching script interpreter paths in /nix/store/7l2xn0y8y5f9z7di5qqhs56jhnps1gm0-mutt-1.9.5
/nix/store/7l2xn0y8y5f9z7di5qqhs56jhnps1gm0-mutt-1.9.5/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/7l2xn0y8y5f9z7di5qqhs56jhnps1gm0-mutt-1.9.5/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/lizm7q36j5sf5524bw9gsykflv9i2l7z-perl-5.24.3/bin/perl -w"
/nix/store/7l2xn0y8y5f9z7di5qqhs56jhnps1gm0-mutt-1.9.5/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/7l2xn0y8y5f9z7di5qqhs56jhnps1gm0-mutt-1.9.5
```
