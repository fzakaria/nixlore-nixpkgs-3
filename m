From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlsfonts: 1.0.5 -> 1.0.6
Date: Sun, 18 Mar 2018 19:59:31 +0000
Message-ID: <37248.c374039519@nixpkgs.nixlore.dev>
In-Reply-To: <37248@nixpkgs.nixlore.dev>
References: <37248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37248#issuecomment-374039519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37248&attempt_id=1dc83e22-0958-4abe-9c7f-7d8075b13989)

Attempted: xlsfonts

Partial log (click to expand)
```
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jsh20yqlbw73iw6bdq0v6c38pwl7l0cf-xlsfonts-1.0.6
shrinking /nix/store/jsh20yqlbw73iw6bdq0v6c38pwl7l0cf-xlsfonts-1.0.6/bin/xlsfonts
gzipping man pages under /nix/store/jsh20yqlbw73iw6bdq0v6c38pwl7l0cf-xlsfonts-1.0.6/share/man/
strip is /nix/store/5x9nfqa9sxj1dr9z8ln8sy9q6mhkkcqs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jsh20yqlbw73iw6bdq0v6c38pwl7l0cf-xlsfonts-1.0.6/bin
patching script interpreter paths in /nix/store/jsh20yqlbw73iw6bdq0v6c38pwl7l0cf-xlsfonts-1.0.6
checking for references to /build in /nix/store/jsh20yqlbw73iw6bdq0v6c38pwl7l0cf-xlsfonts-1.0.6...
/nix/store/jsh20yqlbw73iw6bdq0v6c38pwl7l0cf-xlsfonts-1.0.6
```
