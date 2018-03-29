From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipes: 1.2.0 -> 1.16.1
Date: Thu, 29 Mar 2018 18:42:57 +0000
Message-ID: <38061.c377333641@nixpkgs.nixlore.dev>
In-Reply-To: <38061@nixpkgs.nixlore.dev>
References: <38061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38061#issuecomment-377333641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38061&attempt_id=477abd45-12ee-48d5-8b7c-c87c1a379e33)

Attempted: pipes

Partial log (click to expand)
```
install: invalid user 'bin'
install: invalid user 'bin'
(cd /usr/local/bin; rm -f pcon; ln -f plis pcon)
/bin/sh: line 0: cd: /usr/local/bin: No such file or directory
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rvsid3m1vciyglkwjjvpf1ypdwssjmy3-pipes-1.16.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/rvsid3m1vciyglkwjjvpf1ypdwssjmy3-pipes-1.16.1
checking for references to /build in /nix/store/rvsid3m1vciyglkwjjvpf1ypdwssjmy3-pipes-1.16.1...
/nix/store/rvsid3m1vciyglkwjjvpf1ypdwssjmy3-pipes-1.16.1
```
