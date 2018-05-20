From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.5 -> 1.10.0
Date: Sun, 20 May 2018 23:21:37 +0000
Message-ID: <40846.c390520698@nixpkgs.nixlore.dev>
In-Reply-To: <40846@nixpkgs.nixlore.dev>
References: <40846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40846#issuecomment-390520698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40846&attempt_id=cdad9c52-1720-4575-968d-2c5345979023)

Attempted: mutt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/dlw8yxi89qnfyvm3nj5mqakibss1j4k6-mutt-1.10.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dlw8yxi89qnfyvm3nj5mqakibss1j4k6-mutt-1.10.0/bin
patching script interpreter paths in /nix/store/dlw8yxi89qnfyvm3nj5mqakibss1j4k6-mutt-1.10.0
/nix/store/dlw8yxi89qnfyvm3nj5mqakibss1j4k6-mutt-1.10.0/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/dlw8yxi89qnfyvm3nj5mqakibss1j4k6-mutt-1.10.0/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/dlw8yxi89qnfyvm3nj5mqakibss1j4k6-mutt-1.10.0/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/lizm7q36j5sf5524bw9gsykflv9i2l7z-perl-5.24.3/bin/perl -w"
/nix/store/dlw8yxi89qnfyvm3nj5mqakibss1j4k6-mutt-1.10.0
```
