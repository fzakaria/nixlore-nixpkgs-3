From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttersink: move out of pythonPackages
Date: Thu, 30 Aug 2018 13:25:57 +0000
Message-ID: <45783.c417318371@nixpkgs.nixlore.dev>
In-Reply-To: <45783@nixpkgs.nixlore.dev>
References: <45783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45783#issuecomment-417318371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45783&attempt_id=d8eed927-8a7b-473e-a0c5-d14d70456bd7)

Attempted: buttersink

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xmicg8l0nf3j0sysygm4n263hv71kc52-buttersink-0.6.9
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xmicg8l0nf3j0sysygm4n263hv71kc52-buttersink-0.6.9/lib  /nix/store/xmicg8l0nf3j0sysygm4n263hv71kc52-buttersink-0.6.9/bin
patching script interpreter paths in /nix/store/xmicg8l0nf3j0sysygm4n263hv71kc52-buttersink-0.6.9
/nix/store/xmicg8l0nf3j0sysygm4n263hv71kc52-buttersink-0.6.9/bin/checksumdir: interpreter directive changed from " /bin/sh -e" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/xmicg8l0nf3j0sysygm4n263hv71kc52-buttersink-0.6.9...
wrapping `/nix/store/xmicg8l0nf3j0sysygm4n263hv71kc52-buttersink-0.6.9/bin/buttersink'...
wrapping `/nix/store/xmicg8l0nf3j0sysygm4n263hv71kc52-buttersink-0.6.9/bin/btrfslist'...
/nix/store/xmicg8l0nf3j0sysygm4n263hv71kc52-buttersink-0.6.9
```
