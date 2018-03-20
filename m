From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: 2.7 -> 2.8
Date: Tue, 20 Mar 2018 05:25:06 +0000
Message-ID: <37408.c374480174@nixpkgs.nixlore.dev>
In-Reply-To: <37408@nixpkgs.nixlore.dev>
References: <37408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37408#issuecomment-374480174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37408&attempt_id=97e80281-fabf-48c8-8f52-a86a59640c53)

Attempted: bash-completion

Partial log (click to expand)
```
    /nix/store/svgfjl0v59ff90l6h2gzbsplhbk3aqhp-bash-completion-2.8/share/cmake/bash-completion/bash-completion-config.cmake && \
rm $tmpfile
make[3]: Leaving directory '/tmp/nix-build-bash-completion-2.8.drv-0/bash-completion-2.8'
make[2]: Leaving directory '/tmp/nix-build-bash-completion-2.8.drv-0/bash-completion-2.8'
make[1]: Leaving directory '/tmp/nix-build-bash-completion-2.8.drv-0/bash-completion-2.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/svgfjl0v59ff90l6h2gzbsplhbk3aqhp-bash-completion-2.8
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/svgfjl0v59ff90l6h2gzbsplhbk3aqhp-bash-completion-2.8
checking for references to /tmp/nix-build-bash-completion-2.8.drv-0 in /nix/store/svgfjl0v59ff90l6h2gzbsplhbk3aqhp-bash-completion-2.8...
```
