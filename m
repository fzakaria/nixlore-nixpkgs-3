From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puredata: 0.48-2 -> 0.49-0
Date: Mon, 01 Oct 2018 07:46:09 +0000
Message-ID: <47505.c425817455@nixpkgs.nixlore.dev>
In-Reply-To: <47505@nixpkgs.nixlore.dev>
References: <47505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47505#issuecomment-425817455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47505&attempt_id=c5ba929b-42b8-4c63-8064-0274d7e4c441)

Attempted: puredata

Partial log (click to expand)
```
shrinking /nix/store/cndvzihnrhvqnf2p6cz5w9m2xqindlnh-puredata-0.49-0/bin/pdsend
shrinking /nix/store/cndvzihnrhvqnf2p6cz5w9m2xqindlnh-puredata-0.49-0/bin/.pd-wrapped
gzipping man pages under /nix/store/cndvzihnrhvqnf2p6cz5w9m2xqindlnh-puredata-0.49-0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cndvzihnrhvqnf2p6cz5w9m2xqindlnh-puredata-0.49-0/lib  /nix/store/cndvzihnrhvqnf2p6cz5w9m2xqindlnh-puredata-0.49-0/bin
patching script interpreter paths in /nix/store/cndvzihnrhvqnf2p6cz5w9m2xqindlnh-puredata-0.49-0
/nix/store/cndvzihnrhvqnf2p6cz5w9m2xqindlnh-puredata-0.49-0/lib/pd/tcl/pd-gui.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/cndvzihnrhvqnf2p6cz5w9m2xqindlnh-puredata-0.49-0/bin/pd-gui: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cndvzihnrhvqnf2p6cz5w9m2xqindlnh-puredata-0.49-0...
/nix/store/cndvzihnrhvqnf2p6cz5w9m2xqindlnh-puredata-0.49-0
```
