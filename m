From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fricas: 1.3.3 -> 1.3.4
Date: Thu, 05 Jul 2018 17:23:29 +0000
Message-ID: <43023.c402794828@nixpkgs.nixlore.dev>
In-Reply-To: <43023@nixpkgs.nixlore.dev>
References: <43023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43023#issuecomment-402794828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43023&attempt_id=2772a82d-5586-4588-9a4a-ebdec846df05)

Attempted: fricas

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/zbmbsjm8mg6i7s6fm3zas1bndg24w91x-fricas-1.3.4
/nix/store/zbmbsjm8mg6i7s6fm3zas1bndg24w91x-fricas-1.3.4/lib/fricas/target/x86_64-linux-gnu/lib/htsearch: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
basename: invalid option -- 'f'
Try 'basename --help' for more information.
/nix/store/zbmbsjm8mg6i7s6fm3zas1bndg24w91x-fricas-1.3.4/lib/fricas/target/x86_64-linux-gnu/lib/SPADEDIT: interpreter directive changed from " /bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/zbmbsjm8mg6i7s6fm3zas1bndg24w91x-fricas-1.3.4/lib/fricas/target/x86_64-linux-gnu/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh -"
/nix/store/zbmbsjm8mg6i7s6fm3zas1bndg24w91x-fricas-1.3.4/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh -"
/nix/store/zbmbsjm8mg6i7s6fm3zas1bndg24w91x-fricas-1.3.4/bin/efricas: interpreter directive changed from "/bin/sh -" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh -"
checking for references to /build in /nix/store/zbmbsjm8mg6i7s6fm3zas1bndg24w91x-fricas-1.3.4...
/nix/store/zbmbsjm8mg6i7s6fm3zas1bndg24w91x-fricas-1.3.4
```
