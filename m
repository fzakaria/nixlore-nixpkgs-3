From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-otp: 1.1.0 -> 1.1.1
Date: Wed, 04 Jul 2018 03:57:13 +0000
Message-ID: <42973.c402356112@nixpkgs.nixlore.dev>
In-Reply-To: <42973@nixpkgs.nixlore.dev>
References: <42973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42973#issuecomment-402356112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42973&attempt_id=c439aa24-e6a6-4985-a3fa-fb5b7f25bed7)

Attempted: passExtensions.pass-otp

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bgy3cgbcp0f0qrhbvszlbsvn7h2a5925-pass-otp-1.1.1
gzipping man pages under /nix/store/bgy3cgbcp0f0qrhbvszlbsvn7h2a5925-pass-otp-1.1.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bgy3cgbcp0f0qrhbvszlbsvn7h2a5925-pass-otp-1.1.1/lib
patching script interpreter paths in /nix/store/bgy3cgbcp0f0qrhbvszlbsvn7h2a5925-pass-otp-1.1.1
/nix/store/bgy3cgbcp0f0qrhbvszlbsvn7h2a5925-pass-otp-1.1.1/lib/password-store/extensions/otp.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bgy3cgbcp0f0qrhbvszlbsvn7h2a5925-pass-otp-1.1.1...
/nix/store/bgy3cgbcp0f0qrhbvszlbsvn7h2a5925-pass-otp-1.1.1
```
