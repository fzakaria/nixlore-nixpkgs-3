From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greybird: 3.22.6 -> 3.22.7
Date: Fri, 30 Mar 2018 19:08:44 +0000
Message-ID: <37801.c377599085@nixpkgs.nixlore.dev>
In-Reply-To: <37801@nixpkgs.nixlore.dev>
References: <37801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37801#issuecomment-377599085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37801&attempt_id=0e28164d-859d-47c8-a0bd-517ae43bbb7e)

Attempted: greybird

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n0amq8jdc9gxcskcag3zbjdpdiaassxx-greybird-3.22.7
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/n0amq8jdc9gxcskcag3zbjdpdiaassxx-greybird-3.22.7
/nix/store/n0amq8jdc9gxcskcag3zbjdpdiaassxx-greybird-3.22.7/share/themes/Greybird/gtk-3.0/parse-sass.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/n0amq8jdc9gxcskcag3zbjdpdiaassxx-greybird-3.22.7...
/nix/store/n0amq8jdc9gxcskcag3zbjdpdiaassxx-greybird-3.22.7
```
