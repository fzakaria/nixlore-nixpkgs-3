From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutemaze: 1.2.3 -> 1.2.4
Date: Sun, 22 Jul 2018 03:01:42 +0000
Message-ID: <43946.c406837534@nixpkgs.nixlore.dev>
In-Reply-To: <43946@nixpkgs.nixlore.dev>
References: <43946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43946#issuecomment-406837534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43946&attempt_id=203b7845-28e1-4fc5-b553-6434e8c17df6)

Attempted: cutemaze

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dijazaya55f4wn2qh9i6qfjy7r3pn7rg-cutemaze-1.2.4
shrinking /nix/store/dijazaya55f4wn2qh9i6qfjy7r3pn7rg-cutemaze-1.2.4/bin/cutemaze
gzipping man pages under /nix/store/dijazaya55f4wn2qh9i6qfjy7r3pn7rg-cutemaze-1.2.4/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dijazaya55f4wn2qh9i6qfjy7r3pn7rg-cutemaze-1.2.4/bin
patching script interpreter paths in /nix/store/dijazaya55f4wn2qh9i6qfjy7r3pn7rg-cutemaze-1.2.4
checking for references to /build in /nix/store/dijazaya55f4wn2qh9i6qfjy7r3pn7rg-cutemaze-1.2.4...
postPatchMkspecs
postPatchMkspecs
/nix/store/dijazaya55f4wn2qh9i6qfjy7r3pn7rg-cutemaze-1.2.4
```
