From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-otp: 1.1.0 -> 1.1.1
Date: Wed, 04 Jul 2018 03:52:09 +0000
Message-ID: <42973.c402355536@nixpkgs.nixlore.dev>
In-Reply-To: <42973@nixpkgs.nixlore.dev>
References: <42973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42973#issuecomment-402355536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42973&attempt_id=06ed1ef1-7048-4213-942d-e15d1d10d2c0)

Attempted: passExtensions.pass-otp

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qam419864q7zv1fllmjpsylw6c0b76y6-pass-otp-1.1.1
gzipping man pages under /nix/store/qam419864q7zv1fllmjpsylw6c0b76y6-pass-otp-1.1.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qam419864q7zv1fllmjpsylw6c0b76y6-pass-otp-1.1.1/lib
patching script interpreter paths in /nix/store/qam419864q7zv1fllmjpsylw6c0b76y6-pass-otp-1.1.1
/nix/store/qam419864q7zv1fllmjpsylw6c0b76y6-pass-otp-1.1.1/lib/password-store/extensions/otp.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/qam419864q7zv1fllmjpsylw6c0b76y6-pass-otp-1.1.1...
/nix/store/qam419864q7zv1fllmjpsylw6c0b76y6-pass-otp-1.1.1
```
