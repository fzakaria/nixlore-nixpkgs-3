From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: do not propagate private dependencies
Date: Tue, 12 Jun 2018 22:05:44 +0000
Message-ID: <41902.c396749853@nixpkgs.nixlore.dev>
In-Reply-To: <41902@nixpkgs.nixlore.dev>
References: <41902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41902#issuecomment-396749853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41902&attempt_id=3f7e842c-a4ed-4ef7-9efb-5c3ba45c425f)

Attempted: SDL2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ajl2v05nsdfmmb7hals0yw735aaj5y4p-SDL2-2.0.8/lib
patching script interpreter paths in /nix/store/ajl2v05nsdfmmb7hals0yw735aaj5y4p-SDL2-2.0.8
checking for references to /build in /nix/store/ajl2v05nsdfmmb7hals0yw735aaj5y4p-SDL2-2.0.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/l9jq1fyhz2snk4mx3p171vvm71rwjqj3-SDL2-2.0.8-dev
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9jq1fyhz2snk4mx3p171vvm71rwjqj3-SDL2-2.0.8-dev/lib  /nix/store/l9jq1fyhz2snk4mx3p171vvm71rwjqj3-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/l9jq1fyhz2snk4mx3p171vvm71rwjqj3-SDL2-2.0.8-dev
/nix/store/l9jq1fyhz2snk4mx3p171vvm71rwjqj3-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/l9jq1fyhz2snk4mx3p171vvm71rwjqj3-SDL2-2.0.8-dev...
/nix/store/ajl2v05nsdfmmb7hals0yw735aaj5y4p-SDL2-2.0.8
```
