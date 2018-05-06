From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkcast: drop and replace with `xscast`
Date: Sun, 06 May 2018 09:07:33 +0000
Message-ID: <40026.c386865073@nixpkgs.nixlore.dev>
In-Reply-To: <40026@nixpkgs.nixlore.dev>
References: <40026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40026#issuecomment-386865073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40026&attempt_id=d0874da1-8eef-4a19-99f8-077630a4db79)

Attempted: xscast

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/cpm8p7fsskgcp6clqcjwam25m8kgxsl0-xscast-unstable-2016-07-26/bin
/nix/store/cpm8p7fsskgcp6clqcjwam25m8kgxsl0-xscast-unstable-2016-07-26/bin/xscast: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cpm8p7fsskgcp6clqcjwam25m8kgxsl0-xscast-unstable-2016-07-26
gzipping man pages under /nix/store/cpm8p7fsskgcp6clqcjwam25m8kgxsl0-xscast-unstable-2016-07-26/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cpm8p7fsskgcp6clqcjwam25m8kgxsl0-xscast-unstable-2016-07-26/bin
patching script interpreter paths in /nix/store/cpm8p7fsskgcp6clqcjwam25m8kgxsl0-xscast-unstable-2016-07-26
checking for references to /build in /nix/store/cpm8p7fsskgcp6clqcjwam25m8kgxsl0-xscast-unstable-2016-07-26...
/nix/store/cpm8p7fsskgcp6clqcjwam25m8kgxsl0-xscast-unstable-2016-07-26
```
