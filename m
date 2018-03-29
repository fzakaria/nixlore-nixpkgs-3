From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml: 5.7 -> 5.7.1
Date: Thu, 29 Mar 2018 18:36:48 +0000
Message-ID: <38060.c377331849@nixpkgs.nixlore.dev>
In-Reply-To: <38060@nixpkgs.nixlore.dev>
References: <38060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38060#issuecomment-377331849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38060&attempt_id=9bb220cd-9bdc-48dc-b446-74f8f409f786)

Attempted: polyml

Partial log (click to expand)
```
shrinking /nix/store/siq3kmd9jhip8f9c0k4qlk963xxsyppa-polyml-5.7.1/bin/poly
shrinking /nix/store/siq3kmd9jhip8f9c0k4qlk963xxsyppa-polyml-5.7.1/bin/polyimport
shrinking /nix/store/siq3kmd9jhip8f9c0k4qlk963xxsyppa-polyml-5.7.1/lib/libpolyml.so.9.0.0
gzipping man pages under /nix/store/siq3kmd9jhip8f9c0k4qlk963xxsyppa-polyml-5.7.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/siq3kmd9jhip8f9c0k4qlk963xxsyppa-polyml-5.7.1/lib  /nix/store/siq3kmd9jhip8f9c0k4qlk963xxsyppa-polyml-5.7.1/bin
patching script interpreter paths in /nix/store/siq3kmd9jhip8f9c0k4qlk963xxsyppa-polyml-5.7.1
/nix/store/siq3kmd9jhip8f9c0k4qlk963xxsyppa-polyml-5.7.1/bin/polyc: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/siq3kmd9jhip8f9c0k4qlk963xxsyppa-polyml-5.7.1...
/nix/store/siq3kmd9jhip8f9c0k4qlk963xxsyppa-polyml-5.7.1
```
