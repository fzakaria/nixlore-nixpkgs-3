From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 10.1.2 -> 11.9.0
Date: Sat, 31 Mar 2018 04:02:52 +0000
Message-ID: <38166.c377663939@nixpkgs.nixlore.dev>
In-Reply-To: <38166@nixpkgs.nixlore.dev>
References: <38166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38166#issuecomment-377663939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38166&attempt_id=fa9231ce-2707-4c16-8fb8-6a023746cd09)

Attempted: pipenv

Partial log (click to expand)
```
/build/pipenv-11.9.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rvcwp8484qsyr6v5ywyv6sczwjm38ja8-pipenv-11.9.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rvcwp8484qsyr6v5ywyv6sczwjm38ja8-pipenv-11.9.0/lib  /nix/store/rvcwp8484qsyr6v5ywyv6sczwjm38ja8-pipenv-11.9.0/bin
patching script interpreter paths in /nix/store/rvcwp8484qsyr6v5ywyv6sczwjm38ja8-pipenv-11.9.0
checking for references to /build in /nix/store/rvcwp8484qsyr6v5ywyv6sczwjm38ja8-pipenv-11.9.0...
wrapping `/nix/store/rvcwp8484qsyr6v5ywyv6sczwjm38ja8-pipenv-11.9.0/bin/pewtwo'...
wrapping `/nix/store/rvcwp8484qsyr6v5ywyv6sczwjm38ja8-pipenv-11.9.0/bin/pipenv'...
wrapping `/nix/store/rvcwp8484qsyr6v5ywyv6sczwjm38ja8-pipenv-11.9.0/bin/pipenv-resolver'...
```
