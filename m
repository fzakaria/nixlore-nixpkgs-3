From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 1.14.6 -> 1.16.1
Date: Sun, 29 Apr 2018 19:16:32 +0000
Message-ID: <39597.c385274353@nixpkgs.nixlore.dev>
In-Reply-To: <39597@nixpkgs.nixlore.dev>
References: <39597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39597#issuecomment-385274353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39597&attempt_id=a616e065-4bed-45e1-a891-dac178f78e9f)

Attempted: vagrant

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mzci68qw8zpwin6bhlbbf3bz933k19zv-linux-pam-1.3.0-doc
strip is /nix/store/a8dd4rd03jylyb82ndx5r9f4rjp0nprn-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mzci68qw8zpwin6bhlbbf3bz933k19zv-linux-pam-1.3.0-doc
checking for references to /build in /nix/store/mzci68qw8zpwin6bhlbbf3bz933k19zv-linux-pam-1.3.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/hw839rj47najgx7yl87v314xnk6i32fl-linux-pam-1.3.0-man
gzipping man pages under /nix/store/hw839rj47najgx7yl87v314xnk6i32fl-linux-pam-1.3.0-man/share/man/
strip is /nix/store/a8dd4rd03jylyb82ndx5r9f4rjp0nprn-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hw839rj47najgx7yl87v314xnk6i32fl-linux-pam-1.3.0-man
checking for references to /build in /nix/store/hw839rj47najgx7yl87v314xnk6i32fl-linux-pam-1.3.0-man...
/nix/store/30yk8n5rwahpf8y4kb9yf12c5vf7ydgs-vagrant-2.0.4
```
