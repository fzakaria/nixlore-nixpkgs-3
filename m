From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: add wrapper to find librsvg
Date: Sun, 06 May 2018 22:00:23 +0000
Message-ID: <40050.c386919847@nixpkgs.nixlore.dev>
In-Reply-To: <40050@nixpkgs.nixlore.dev>
References: <40050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40050#issuecomment-386919847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40050&attempt_id=cd6320f3-3faa-419a-9243-d96a8b895163)

Attempted: dunst

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ci7liih2s9gk6v7dv2vsnrh95yjg75p-dunst-1.3.1/lib  /nix/store/3ci7liih2s9gk6v7dv2vsnrh95yjg75p-dunst-1.3.1/bin
patching script interpreter paths in /nix/store/3ci7liih2s9gk6v7dv2vsnrh95yjg75p-dunst-1.3.1
checking for references to /build in /nix/store/3ci7liih2s9gk6v7dv2vsnrh95yjg75p-dunst-1.3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/zjpf47xi63kqfpkz5jz13lj8w5v4n9j0-dunst-1.3.1-man
gzipping man pages under /nix/store/zjpf47xi63kqfpkz5jz13lj8w5v4n9j0-dunst-1.3.1-man/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zjpf47xi63kqfpkz5jz13lj8w5v4n9j0-dunst-1.3.1-man
checking for references to /build in /nix/store/zjpf47xi63kqfpkz5jz13lj8w5v4n9j0-dunst-1.3.1-man...
/nix/store/3ci7liih2s9gk6v7dv2vsnrh95yjg75p-dunst-1.3.1
```
