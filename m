From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: 0.11 -> 1.1
Date: Thu, 20 Sep 2018 22:40:15 +0000
Message-ID: <47071.c423357263@nixpkgs.nixlore.dev>
In-Reply-To: <47071@nixpkgs.nixlore.dev>
References: <47071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47071#issuecomment-423357263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47071&attempt_id=7311ffca-4226-43a2-9616-005d45280730)

Attempted: earlyoom

Partial log (click to expand)
```
gcc  -Wall -Wextra -DVERSION=\"1.1\" -g -fstack-protector-all -std=gnu99 -o earlyoom sanitize.c main.c kill.c meminfo.c
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kads1iddrviac7968cf3cqsvpy83k7x5-earlyoom-1.1
shrinking /nix/store/kads1iddrviac7968cf3cqsvpy83k7x5-earlyoom-1.1/bin/earlyoom
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kads1iddrviac7968cf3cqsvpy83k7x5-earlyoom-1.1/bin
patching script interpreter paths in /nix/store/kads1iddrviac7968cf3cqsvpy83k7x5-earlyoom-1.1
checking for references to /build in /nix/store/kads1iddrviac7968cf3cqsvpy83k7x5-earlyoom-1.1...
/nix/store/kads1iddrviac7968cf3cqsvpy83k7x5-earlyoom-1.1
```
