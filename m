From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autojump: rework
Date: Fri, 18 May 2018 19:08:55 +0000
Message-ID: <40725.c390304263@nixpkgs.nixlore.dev>
In-Reply-To: <40725@nixpkgs.nixlore.dev>
References: <40725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40725#issuecomment-390304263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40725&attempt_id=413033be-2b2f-4976-853e-b01563ac8ef1)

Attempted: autojump

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6dj1hs4cv8ws51s5vbzshylp0mdrzkp5-autojump-22.5.1
gzipping man pages under /nix/store/6dj1hs4cv8ws51s5vbzshylp0mdrzkp5-autojump-22.5.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6dj1hs4cv8ws51s5vbzshylp0mdrzkp5-autojump-22.5.1/bin
patching script interpreter paths in /nix/store/6dj1hs4cv8ws51s5vbzshylp0mdrzkp5-autojump-22.5.1
/nix/store/6dj1hs4cv8ws51s5vbzshylp0mdrzkp5-autojump-22.5.1/bin/autojump: interpreter directive changed from "/usr/bin/env python" to "/nix/store/vhz9s1dzzbndz032dysnixj8mxyfl30s-python-2.7.14/bin/python"
checking for references to /build in /nix/store/6dj1hs4cv8ws51s5vbzshylp0mdrzkp5-autojump-22.5.1...
/nix/store/6dj1hs4cv8ws51s5vbzshylp0mdrzkp5-autojump-22.5.1
```
