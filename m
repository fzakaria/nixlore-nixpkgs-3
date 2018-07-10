From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Tue, 10 Jul 2018 14:25:12 +0000
Message-ID: <43282.c403841614@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#issuecomment-403841614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43282&attempt_id=bd5d6673-38ec-4e7e-b039-8c9ea35432f3)

Attempted: lambda-mod-zsh-theme, nix-zsh-completions

Partial log (click to expand)
```
installing
patching script interpreter paths in .
./lambda-mod.zsh-theme: interpreter directive changed from "/usr/bin/env zsh" to "/nix/store/l322yvzki4qlkjlfqfinlxsqj0j6rpy5-zsh-5.5.1/bin/zsh"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9x2gwqwr47qv0bazh6dmwg1vxbj8ivl9-lambda-mod-zsh-theme-unstable-2017-10-08
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9x2gwqwr47qv0bazh6dmwg1vxbj8ivl9-lambda-mod-zsh-theme-unstable-2017-10-08
checking for references to /build in /nix/store/9x2gwqwr47qv0bazh6dmwg1vxbj8ivl9-lambda-mod-zsh-theme-unstable-2017-10-08...
/nix/store/9x2gwqwr47qv0bazh6dmwg1vxbj8ivl9-lambda-mod-zsh-theme-unstable-2017-10-08
/nix/store/kb9dzgvh70k3jfmvrnqmwzs5xkyzvmsf-nix-zsh-completions-0.4.0
```
