From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf: 3.5 -> 3.6
Date: Wed, 04 Jul 2018 06:48:40 +0000
Message-ID: <43002.c402380669@nixpkgs.nixlore.dev>
In-Reply-To: <43002@nixpkgs.nixlore.dev>
References: <43002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43002#issuecomment-402380669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43002&attempt_id=d028d397-4a55-45a4-a5e1-b24b7d117ba3)

Attempted: iperf

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6d74q9zbwmbzhvrg4aca1xjfj0gwin4p-iperf-3.6
shrinking /nix/store/6d74q9zbwmbzhvrg4aca1xjfj0gwin4p-iperf-3.6/lib/libiperf.so.0.0.0
shrinking /nix/store/6d74q9zbwmbzhvrg4aca1xjfj0gwin4p-iperf-3.6/bin/iperf3
gzipping man pages under /nix/store/6d74q9zbwmbzhvrg4aca1xjfj0gwin4p-iperf-3.6/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6d74q9zbwmbzhvrg4aca1xjfj0gwin4p-iperf-3.6/lib  /nix/store/6d74q9zbwmbzhvrg4aca1xjfj0gwin4p-iperf-3.6/bin
patching script interpreter paths in /nix/store/6d74q9zbwmbzhvrg4aca1xjfj0gwin4p-iperf-3.6
checking for references to /build in /nix/store/6d74q9zbwmbzhvrg4aca1xjfj0gwin4p-iperf-3.6...
/nix/store/6d74q9zbwmbzhvrg4aca1xjfj0gwin4p-iperf-3.6
```
