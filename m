From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pcstat: init at (shortRev 91a7346)
Date: Mon, 12 Mar 2018 13:42:00 +0000
Message-ID: <33643.c372313166@nixpkgs.nixlore.dev>
In-Reply-To: <33643@nixpkgs.nixlore.dev>
References: <33643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33643#issuecomment-372313166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33643&attempt_id=308d3100-d0f9-4c96-9dd0-cd59a9113ad4)

Attempted: pcstat

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ny32w6nycqz2xcgbawy5fp4ap9c9cr9x-pcstat-2017-05-28-bin/bin 
patching script interpreter paths in /nix/store/ny32w6nycqz2xcgbawy5fp4ap9c9cr9x-pcstat-2017-05-28-bin
checking for references to /tmp/nix-build-pcstat-2017-05-28.drv-0 in /nix/store/ny32w6nycqz2xcgbawy5fp4ap9c9cr9x-pcstat-2017-05-28-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/16vadhkwldp9a3z6zkdslqkwj8lm7lkx-pcstat-2017-05-28
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/16vadhkwldp9a3z6zkdslqkwj8lm7lkx-pcstat-2017-05-28
checking for references to /tmp/nix-build-pcstat-2017-05-28.drv-0 in /nix/store/16vadhkwldp9a3z6zkdslqkwj8lm7lkx-pcstat-2017-05-28...
/nix/store/ny32w6nycqz2xcgbawy5fp4ap9c9cr9x-pcstat-2017-05-28-bin
```
