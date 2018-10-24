From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.17.4 -> 0.17.5
Date: Wed, 24 Oct 2018 10:01:02 +0000
Message-ID: <48944.c432594507@nixpkgs.nixlore.dev>
In-Reply-To: <48944@nixpkgs.nixlore.dev>
References: <48944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48944#issuecomment-432594507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48944&attempt_id=12ffc4ed-9e58-469f-ad21-9913a0314890)

Attempted: fzf

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/kasnwx15d06bndqaqazgsp8ngidfrd96-fzf-0.17.5-bin/bin
patching script interpreter paths in /nix/store/kasnwx15d06bndqaqazgsp8ngidfrd96-fzf-0.17.5-bin
/nix/store/kasnwx15d06bndqaqazgsp8ngidfrd96-fzf-0.17.5-bin/bin/fzf-share: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/kasnwx15d06bndqaqazgsp8ngidfrd96-fzf-0.17.5-bin/bin/fzf-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/m9vkh55xah903jmzb3hm5rqj80akbzna-fzf-0.17.5
gzipping man pages under /nix/store/riwi28pa5ahpr2p3p9h7iz4nzfyf4n93-fzf-0.17.5-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/riwi28pa5ahpr2p3p9h7iz4nzfyf4n93-fzf-0.17.5-man
/nix/store/kasnwx15d06bndqaqazgsp8ngidfrd96-fzf-0.17.5-bin
```
