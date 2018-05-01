From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extremetuxracer: 0.7.4 -> 0.7.5
Date: Tue, 01 May 2018 00:39:55 +0000
Message-ID: <39780.c385570170@nixpkgs.nixlore.dev>
In-Reply-To: <39780@nixpkgs.nixlore.dev>
References: <39780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39780#issuecomment-385570170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39780&attempt_id=66c24420-6df9-4f0b-9726-d244a4029c2f)

Attempted: extremetuxracer

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/etr-0.7.5'
make[1]: Leaving directory '/build/etr-0.7.5'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5fgz9wq012pr1dqla8qvly81bsx1dihw-extremetuxracer-0.7.5
shrinking /nix/store/5fgz9wq012pr1dqla8qvly81bsx1dihw-extremetuxracer-0.7.5/bin/etr
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5fgz9wq012pr1dqla8qvly81bsx1dihw-extremetuxracer-0.7.5/bin
patching script interpreter paths in /nix/store/5fgz9wq012pr1dqla8qvly81bsx1dihw-extremetuxracer-0.7.5
checking for references to /build in /nix/store/5fgz9wq012pr1dqla8qvly81bsx1dihw-extremetuxracer-0.7.5...
```
