From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmspack: 0.6alpha -> 0.7.1alpha
Date: Wed, 15 Aug 2018 22:33:42 +0000
Message-ID: <45093.c413360152@nixpkgs.nixlore.dev>
In-Reply-To: <45093@nixpkgs.nixlore.dev>
References: <45093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45093#issuecomment-413360152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45093&attempt_id=b3cff97d-0b24-42a1-8bf1-7ffc50284f6a)

Attempted: libmspack

Partial log (click to expand)
```
shrinking /nix/store/8nmj3k80cmz1ani5xn7b1k0wl29kw82k-libmspack-0.7.1alpha/bin/oabextract
shrinking /nix/store/8nmj3k80cmz1ani5xn7b1k0wl29kw82k-libmspack-0.7.1alpha/bin/msexpand
shrinking /nix/store/8nmj3k80cmz1ani5xn7b1k0wl29kw82k-libmspack-0.7.1alpha/bin/chmextract
shrinking /nix/store/8nmj3k80cmz1ani5xn7b1k0wl29kw82k-libmspack-0.7.1alpha/bin/cabrip
shrinking /nix/store/8nmj3k80cmz1ani5xn7b1k0wl29kw82k-libmspack-0.7.1alpha/lib/libmspack.so.0.1.0
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8nmj3k80cmz1ani5xn7b1k0wl29kw82k-libmspack-0.7.1alpha/lib  /nix/store/8nmj3k80cmz1ani5xn7b1k0wl29kw82k-libmspack-0.7.1alpha/bin
patching script interpreter paths in /nix/store/8nmj3k80cmz1ani5xn7b1k0wl29kw82k-libmspack-0.7.1alpha
checking for references to /build in /nix/store/8nmj3k80cmz1ani5xn7b1k0wl29kw82k-libmspack-0.7.1alpha...
/nix/store/8nmj3k80cmz1ani5xn7b1k0wl29kw82k-libmspack-0.7.1alpha
```
