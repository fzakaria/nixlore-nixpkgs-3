From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.17.4 -> 0.17.5
Date: Wed, 24 Oct 2018 10:00:48 +0000
Message-ID: <48944.c432594447@nixpkgs.nixlore.dev>
In-Reply-To: <48944@nixpkgs.nixlore.dev>
References: <48944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48944#issuecomment-432594447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48944&attempt_id=0345f798-3ccf-441e-a50b-5a83679d73b7)

Attempted: fzf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cb3waq5nm7yw8i14c55zar7v9jgfz69x-fzf-0.17.5
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cb3waq5nm7yw8i14c55zar7v9jgfz69x-fzf-0.17.5
checking for references to /build in /nix/store/cb3waq5nm7yw8i14c55zar7v9jgfz69x-fzf-0.17.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/n0zp7h0cj45q51pxh9m0hr6a5cz3ghqa-fzf-0.17.5-man
gzipping man pages under /nix/store/n0zp7h0cj45q51pxh9m0hr6a5cz3ghqa-fzf-0.17.5-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/n0zp7h0cj45q51pxh9m0hr6a5cz3ghqa-fzf-0.17.5-man
checking for references to /build in /nix/store/n0zp7h0cj45q51pxh9m0hr6a5cz3ghqa-fzf-0.17.5-man...
/nix/store/jjgmk73hbc5w11q8v29jgzng94xxv7g7-fzf-0.17.5-bin
```
