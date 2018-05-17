From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: 6.6.0 -> 6.8.0
Date: Thu, 17 May 2018 11:19:05 +0000
Message-ID: <40653.c389832502@nixpkgs.nixlore.dev>
In-Reply-To: <40653@nixpkgs.nixlore.dev>
References: <40653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40653#issuecomment-389832502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40653&attempt_id=55c14bde-d82d-4203-94b5-747b91a3e5c0)

Attempted: mlt

Partial log (click to expand)
```
shrinking /nix/store/gf68jhhfnimm9jl09y32pi7ksndg8psg-mlt-6.8.0/lib/mlt/libmltvideostab.so
shrinking /nix/store/gf68jhhfnimm9jl09y32pi7ksndg8psg-mlt-6.8.0/lib/mlt/libmltvmfx.so
shrinking /nix/store/gf68jhhfnimm9jl09y32pi7ksndg8psg-mlt-6.8.0/lib/mlt/libmltxine.so
shrinking /nix/store/gf68jhhfnimm9jl09y32pi7ksndg8psg-mlt-6.8.0/lib/mlt/libmltxml.so
shrinking /nix/store/gf68jhhfnimm9jl09y32pi7ksndg8psg-mlt-6.8.0/bin/.melt-wrapped
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gf68jhhfnimm9jl09y32pi7ksndg8psg-mlt-6.8.0/lib  /nix/store/gf68jhhfnimm9jl09y32pi7ksndg8psg-mlt-6.8.0/bin
patching script interpreter paths in /nix/store/gf68jhhfnimm9jl09y32pi7ksndg8psg-mlt-6.8.0
checking for references to /build in /nix/store/gf68jhhfnimm9jl09y32pi7ksndg8psg-mlt-6.8.0...
/nix/store/gf68jhhfnimm9jl09y32pi7ksndg8psg-mlt-6.8.0
```
