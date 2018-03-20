From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-python: 0.2.3 -> 0.2.4
Date: Tue, 20 Mar 2018 09:31:03 +0000
Message-ID: <37400.c374530787@nixpkgs.nixlore.dev>
In-Reply-To: <37400@nixpkgs.nixlore.dev>
References: <37400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37400#issuecomment-374530787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37400&attempt_id=b3e2cc38-e932-4a1d-862b-049708cb26c9)

Attempted: python2.pkgs.neovim, python3.pkgs.neovim

Partial log (click to expand)
```
checking for references to /build in /nix/store/zc07hraq95rzb8dzq99yk7a4qnlprpkw-python3.6-neovim-0.2.4...
/build/neovim-0.2.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hj5fndxv74jqpsgggn14i5x0way5cry3-python2.7-neovim-0.2.4
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hj5fndxv74jqpsgggn14i5x0way5cry3-python2.7-neovim-0.2.4/lib
patching script interpreter paths in /nix/store/hj5fndxv74jqpsgggn14i5x0way5cry3-python2.7-neovim-0.2.4
checking for references to /build in /nix/store/hj5fndxv74jqpsgggn14i5x0way5cry3-python2.7-neovim-0.2.4...
/nix/store/hj5fndxv74jqpsgggn14i5x0way5cry3-python2.7-neovim-0.2.4
/nix/store/zc07hraq95rzb8dzq99yk7a4qnlprpkw-python3.6-neovim-0.2.4
```
