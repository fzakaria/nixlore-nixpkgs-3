From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: 0.6.2 -> 0.6.4
Date: Tue, 10 Jul 2018 17:20:29 +0000
Message-ID: <43291.c403900963@nixpkgs.nixlore.dev>
In-Reply-To: <43291@nixpkgs.nixlore.dev>
References: <43291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43291#issuecomment-403900963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43291&attempt_id=3c4d1e85-672e-46ad-bfe1-3e9255da6ec5)

Attempted: julia

Partial log (click to expand)
```
strings/util.jl
strings/io.jl
strings/utf8proc.jl
parse.jl
shell.jl
regex.jl
pcre.jl
show.jl
building of '/nix/store/ddy577rvjibvkna7zb14hwihx8in88hw-julia-0.6.4.drv' timed out after 3600 seconds
error: build of '/nix/store/ddy577rvjibvkna7zb14hwihx8in88hw-julia-0.6.4.drv' failed
```
