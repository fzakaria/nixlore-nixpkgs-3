From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds vim-rooter plugin
Date: Tue, 20 Feb 2018 08:53:16 +0000
Message-ID: <35165.c366909043@nixpkgs.nixlore.dev>
In-Reply-To: <35165@nixpkgs.nixlore.dev>
References: <35165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35165#issuecomment-366909043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35165&attempt_id=f009f95f-986c-4eaa-9c53-f42c35a5a118)

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k5kk1msrr6s0cnnarys1ml0kdap7nwh6-vimplugin-vim-rooter-2017-11-20
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/k5kk1msrr6s0cnnarys1ml0kdap7nwh6-vimplugin-vim-rooter-2017-11-20
/nix/store/k5kk1msrr6s0cnnarys1ml0kdap7nwh6-vimplugin-vim-rooter-2017-11-20/share/vim-plugins/vim-rooter/test/test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/k5kk1msrr6s0cnnarys1ml0kdap7nwh6-vimplugin-vim-rooter-2017-11-20...
/nix/store/k5kk1msrr6s0cnnarys1ml0kdap7nwh6-vimplugin-vim-rooter-2017-11-20
```
