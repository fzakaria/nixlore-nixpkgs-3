From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: 2.7 -> 2.8
Date: Tue, 20 Mar 2018 05:25:10 +0000
Message-ID: <37408.c374480186@nixpkgs.nixlore.dev>
In-Reply-To: <37408@nixpkgs.nixlore.dev>
References: <37408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37408#issuecomment-374480186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37408&attempt_id=acca5717-d75b-4df4-88d2-27a3f6656f98)

Attempted: bash-completion

Partial log (click to expand)
```
    /nix/store/dh4vb438yr7rbxgva0j8pnl5fx07n4dz-bash-completion-2.8/share/cmake/bash-completion/bash-completion-config.cmake && \
rm $tmpfile
make[3]: Leaving directory '/build/bash-completion-2.8'
make[2]: Leaving directory '/build/bash-completion-2.8'
make[1]: Leaving directory '/build/bash-completion-2.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dh4vb438yr7rbxgva0j8pnl5fx07n4dz-bash-completion-2.8
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dh4vb438yr7rbxgva0j8pnl5fx07n4dz-bash-completion-2.8
checking for references to /build in /nix/store/dh4vb438yr7rbxgva0j8pnl5fx07n4dz-bash-completion-2.8...
```
