From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.5.0 -> 0.5.1
Date: Mon, 13 Aug 2018 12:28:05 +0000
Message-ID: <44700.c412501187@nixpkgs.nixlore.dev>
In-Reply-To: <44700@nixpkgs.nixlore.dev>
References: <44700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44700#issuecomment-412501187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44700&attempt_id=5d5b2b7c-dd77-4719-a4e7-2bfe55c6954c)

Attempted: skim

Partial log (click to expand)
```
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/plvs5jb6mldpj4nwplbf1pw77dj7ns16-skim-0.5.1/bin
patching script interpreter paths in /nix/store/plvs5jb6mldpj4nwplbf1pw77dj7ns16-skim-0.5.1
/nix/store/plvs5jb6mldpj4nwplbf1pw77dj7ns16-skim-0.5.1/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/plvs5jb6mldpj4nwplbf1pw77dj7ns16-skim-0.5.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/v99p7hnv1zyqc7fh4v517x1w9cnk5pf8-skim-0.5.1-vim
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v99p7hnv1zyqc7fh4v517x1w9cnk5pf8-skim-0.5.1-vim
checking for references to /build in /nix/store/v99p7hnv1zyqc7fh4v517x1w9cnk5pf8-skim-0.5.1-vim...
/nix/store/plvs5jb6mldpj4nwplbf1pw77dj7ns16-skim-0.5.1
```
