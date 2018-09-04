From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puredata: 0.48-0 -> 0.48-2
Date: Tue, 04 Sep 2018 21:36:38 +0000
Message-ID: <46065.c418526211@nixpkgs.nixlore.dev>
In-Reply-To: <46065@nixpkgs.nixlore.dev>
References: <46065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46065#issuecomment-418526211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46065&attempt_id=25897159-026c-42fb-8b13-d151e039d73a)

Attempted: puredata

Partial log (click to expand)
```
shrinking /nix/store/3bz4qjw38sfnfgaachwwfhr1w83fqpb0-puredata-0.48-2/bin/.pd-wrapped
shrinking /nix/store/3bz4qjw38sfnfgaachwwfhr1w83fqpb0-puredata-0.48-2/bin/pdreceive
shrinking /nix/store/3bz4qjw38sfnfgaachwwfhr1w83fqpb0-puredata-0.48-2/bin/pdsend
gzipping man pages under /nix/store/3bz4qjw38sfnfgaachwwfhr1w83fqpb0-puredata-0.48-2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3bz4qjw38sfnfgaachwwfhr1w83fqpb0-puredata-0.48-2/lib  /nix/store/3bz4qjw38sfnfgaachwwfhr1w83fqpb0-puredata-0.48-2/bin
patching script interpreter paths in /nix/store/3bz4qjw38sfnfgaachwwfhr1w83fqpb0-puredata-0.48-2
/nix/store/3bz4qjw38sfnfgaachwwfhr1w83fqpb0-puredata-0.48-2/lib/pd/tcl/pd-gui.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/3bz4qjw38sfnfgaachwwfhr1w83fqpb0-puredata-0.48-2/bin/pd-gui: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3bz4qjw38sfnfgaachwwfhr1w83fqpb0-puredata-0.48-2...
```
