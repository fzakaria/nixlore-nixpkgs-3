From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httperf: init at 0.9.1
Date: Fri, 27 Jul 2018 01:00:00 +0000
Message-ID: <44095.c408279492@nixpkgs.nixlore.dev>
In-Reply-To: <44095@nixpkgs.nixlore.dev>
References: <44095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44095#issuecomment-408279492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44095&attempt_id=ca76f5ad-c241-4b94-8a31-22cb72c8cdbc)

Attempted: httperf

Partial log (click to expand)
```
copied 'src/httperf' -> '/nix/store/a0dpzvamndp4jkcs8nmrrv08ax9pqm0k-httperf-0.9.1/bin/httperf'
removed 'src/httperf'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a0dpzvamndp4jkcs8nmrrv08ax9pqm0k-httperf-0.9.1
shrinking /nix/store/a0dpzvamndp4jkcs8nmrrv08ax9pqm0k-httperf-0.9.1/bin/httperf
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0dpzvamndp4jkcs8nmrrv08ax9pqm0k-httperf-0.9.1/bin
patching script interpreter paths in /nix/store/a0dpzvamndp4jkcs8nmrrv08ax9pqm0k-httperf-0.9.1
checking for references to /build in /nix/store/a0dpzvamndp4jkcs8nmrrv08ax9pqm0k-httperf-0.9.1...
/nix/store/a0dpzvamndp4jkcs8nmrrv08ax9pqm0k-httperf-0.9.1
```
