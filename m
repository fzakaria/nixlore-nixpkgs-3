From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-python: 0.2.3 -> 0.2.4
Date: Tue, 20 Mar 2018 09:28:17 +0000
Message-ID: <37400.c374529973@nixpkgs.nixlore.dev>
In-Reply-To: <37400@nixpkgs.nixlore.dev>
References: <37400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37400#issuecomment-374529973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37400&attempt_id=34d69cdb-2a17-40e5-8849-eccc94165954)

Attempted: python2.pkgs.neovim, python3.pkgs.neovim

Partial log (click to expand)
```
Successfully installed neovim-0.2.4
/build/neovim-0.2.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ig4nl8h9h4r2rn77hbsrzvgkd102q871-python3.6-neovim-0.2.4
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ig4nl8h9h4r2rn77hbsrzvgkd102q871-python3.6-neovim-0.2.4/lib
patching script interpreter paths in /nix/store/ig4nl8h9h4r2rn77hbsrzvgkd102q871-python3.6-neovim-0.2.4
checking for references to /build in /nix/store/ig4nl8h9h4r2rn77hbsrzvgkd102q871-python3.6-neovim-0.2.4...
/nix/store/9dmbcsm5xrgqaqja8ak483j2nsk1xzpy-python2.7-neovim-0.2.4
/nix/store/ig4nl8h9h4r2rn77hbsrzvgkd102q871-python3.6-neovim-0.2.4
```
