From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heaptrack: 2018-01-28 -> 1.1.0
Date: Mon, 21 May 2018 21:28:25 +0000
Message-ID: <40894.c390788503@nixpkgs.nixlore.dev>
In-Reply-To: <40894@nixpkgs.nixlore.dev>
References: <40894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40894#issuecomment-390788503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40894&attempt_id=03373673-643e-43ef-8038-b5114db7012a)

Attempted: heaptrack

Partial log (click to expand)
```
shrinking /nix/store/8gs8q3z09p6yqz98z2vsnlyavqzj9kpf-heaptrack-1.1.0/lib/heaptrack/libheaptrack_preload.so
shrinking /nix/store/8gs8q3z09p6yqz98z2vsnlyavqzj9kpf-heaptrack-1.1.0/lib/heaptrack/libheaptrack_inject.so
shrinking /nix/store/8gs8q3z09p6yqz98z2vsnlyavqzj9kpf-heaptrack-1.1.0/lib/heaptrack/libexec/heaptrack_interpret
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8gs8q3z09p6yqz98z2vsnlyavqzj9kpf-heaptrack-1.1.0/lib  /nix/store/8gs8q3z09p6yqz98z2vsnlyavqzj9kpf-heaptrack-1.1.0/bin
patching script interpreter paths in /nix/store/8gs8q3z09p6yqz98z2vsnlyavqzj9kpf-heaptrack-1.1.0
/nix/store/8gs8q3z09p6yqz98z2vsnlyavqzj9kpf-heaptrack-1.1.0/bin/heaptrack: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/8gs8q3z09p6yqz98z2vsnlyavqzj9kpf-heaptrack-1.1.0...
postPatchMkspecs
/nix/store/8gs8q3z09p6yqz98z2vsnlyavqzj9kpf-heaptrack-1.1.0
```
