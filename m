From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 4.0.0 -> 4.0.2
Date: Sun, 20 May 2018 23:20:40 +0000
Message-ID: <40847.c390520633@nixpkgs.nixlore.dev>
In-Reply-To: <40847@nixpkgs.nixlore.dev>
References: <40847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40847#issuecomment-390520633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40847&attempt_id=5ca5fbff-6ce7-4bc4-9003-847392a0264d)

Attempted: neofetch

Partial log (click to expand)
```
install flags: install PREFIX=\$\(out\) SYSCONFDIR=\$\(out\)/etc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wd41qgk1pb0vhspkg8k9jdm009hjzjxq-neofetch-4.0.2
gzipping man pages under /nix/store/wd41qgk1pb0vhspkg8k9jdm009hjzjxq-neofetch-4.0.2/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wd41qgk1pb0vhspkg8k9jdm009hjzjxq-neofetch-4.0.2/bin
patching script interpreter paths in /nix/store/wd41qgk1pb0vhspkg8k9jdm009hjzjxq-neofetch-4.0.2
/nix/store/wd41qgk1pb0vhspkg8k9jdm009hjzjxq-neofetch-4.0.2/bin/neofetch: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/wd41qgk1pb0vhspkg8k9jdm009hjzjxq-neofetch-4.0.2...
/nix/store/wd41qgk1pb0vhspkg8k9jdm009hjzjxq-neofetch-4.0.2
```
