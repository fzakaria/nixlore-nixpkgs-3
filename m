From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.1.2 -> 0.1.3
Date: Sun, 25 Feb 2018 10:26:01 +0000
Message-ID: <35526.c368298453@nixpkgs.nixlore.dev>
In-Reply-To: <35526@nixpkgs.nixlore.dev>
References: <35526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35526#issuecomment-368298453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35526&attempt_id=bb4612ed-18ed-4714-9687-8a33c50045c2)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xjwxi1j4j982f6yv1hffrh9ghjanzd6k-sit-0.1.3
shrinking /nix/store/xjwxi1j4j982f6yv1hffrh9ghjanzd6k-sit-0.1.3/bin/sit-web
shrinking /nix/store/xjwxi1j4j982f6yv1hffrh9ghjanzd6k-sit-0.1.3/bin/sit
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xjwxi1j4j982f6yv1hffrh9ghjanzd6k-sit-0.1.3/bin 
patching script interpreter paths in /nix/store/xjwxi1j4j982f6yv1hffrh9ghjanzd6k-sit-0.1.3
checking for references to /tmp/nix-build-sit-0.1.3.drv-0 in /nix/store/xjwxi1j4j982f6yv1hffrh9ghjanzd6k-sit-0.1.3...
/nix/store/xjwxi1j4j982f6yv1hffrh9ghjanzd6k-sit-0.1.3
```
