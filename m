From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssdeep: 2.13 -> 2.14.1
Date: Thu, 16 Aug 2018 13:13:19 +0000
Message-ID: <45114.c413540743@nixpkgs.nixlore.dev>
In-Reply-To: <45114@nixpkgs.nixlore.dev>
References: <45114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45114#issuecomment-413540743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45114&attempt_id=c337b2d5-3fb3-4156-9446-8e1dd32dd47c)

Attempted: ssdeep

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ahh1ylyfnhbkrxjrgw8dsvk3c6k7cbqv-ssdeep-2.14.1
shrinking /nix/store/ahh1ylyfnhbkrxjrgw8dsvk3c6k7cbqv-ssdeep-2.14.1/bin/ssdeep
shrinking /nix/store/ahh1ylyfnhbkrxjrgw8dsvk3c6k7cbqv-ssdeep-2.14.1/lib/libfuzzy.so.2.1.0
gzipping man pages under /nix/store/ahh1ylyfnhbkrxjrgw8dsvk3c6k7cbqv-ssdeep-2.14.1/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahh1ylyfnhbkrxjrgw8dsvk3c6k7cbqv-ssdeep-2.14.1/lib  /nix/store/ahh1ylyfnhbkrxjrgw8dsvk3c6k7cbqv-ssdeep-2.14.1/bin
patching script interpreter paths in /nix/store/ahh1ylyfnhbkrxjrgw8dsvk3c6k7cbqv-ssdeep-2.14.1
checking for references to /build in /nix/store/ahh1ylyfnhbkrxjrgw8dsvk3c6k7cbqv-ssdeep-2.14.1...
/nix/store/ahh1ylyfnhbkrxjrgw8dsvk3c6k7cbqv-ssdeep-2.14.1
```
