From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herwig 7.1.3
Date: Thu, 31 May 2018 00:33:27 +0000
Message-ID: <41283.c393363235@nixpkgs.nixlore.dev>
In-Reply-To: <41283@nixpkgs.nixlore.dev>
References: <41283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41283#issuecomment-393363235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41283&attempt_id=69612a23-b4ed-4ee2-921a-1acf37beef9a)

Attempted: herwig, thepeg

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-herwig-7.1.3.drv-0/Herwig-7.1.3'
make[1]: Leaving directory '/private/tmp/nix-build-herwig-7.1.3.drv-0/Herwig-7.1.3'
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2y3wqrfh4vz5vp2lca5n3nqp0b3k2l2a-herwig-7.1.3/lib  /nix/store/2y3wqrfh4vz5vp2lca5n3nqp0b3k2l2a-herwig-7.1.3/bin
patching script interpreter paths in /nix/store/2y3wqrfh4vz5vp2lca5n3nqp0b3k2l2a-herwig-7.1.3
/nix/store/2y3wqrfh4vz5vp2lca5n3nqp0b3k2l2a-herwig-7.1.3/bin/herwig-config: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/2y3wqrfh4vz5vp2lca5n3nqp0b3k2l2a-herwig-7.1.3
/nix/store/xy2q5h07x92i8kqhwpy3sxb4wslavhvr-thepeg-2.1.3
```
