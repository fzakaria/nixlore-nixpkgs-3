From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.2.2
Date: Sun, 19 Aug 2018 22:39:33 +0000
Message-ID: <44192.c414161058@nixpkgs.nixlore.dev>
In-Reply-To: <44192@nixpkgs.nixlore.dev>
References: <44192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44192#issuecomment-414161058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44192&attempt_id=4c9a2665-a289-4c0d-92d2-6253f9a26d64)

Attempted: consul

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0sxkvhvr33kqzw8s4kn7p45vwhfpfhd3-consul-1.2.2-bin
shrinking /nix/store/0sxkvhvr33kqzw8s4kn7p45vwhfpfhd3-consul-1.2.2-bin/bin/certgen
shrinking /nix/store/0sxkvhvr33kqzw8s4kn7p45vwhfpfhd3-consul-1.2.2-bin/bin/consul
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0sxkvhvr33kqzw8s4kn7p45vwhfpfhd3-consul-1.2.2-bin/bin
patching script interpreter paths in /nix/store/0sxkvhvr33kqzw8s4kn7p45vwhfpfhd3-consul-1.2.2-bin
checking for references to /build in /nix/store/0sxkvhvr33kqzw8s4kn7p45vwhfpfhd3-consul-1.2.2-bin...
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
/nix/store/0sxkvhvr33kqzw8s4kn7p45vwhfpfhd3-consul-1.2.2-bin
```
