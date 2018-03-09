From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.4.10 -> 1.5.0
Date: Fri, 09 Mar 2018 03:31:38 +0000
Message-ID: <36598.c371702892@nixpkgs.nixlore.dev>
In-Reply-To: <36598@nixpkgs.nixlore.dev>
References: <36598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36598#issuecomment-371702892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36598&attempt_id=df069705-54e6-4419-a9b4-f5ac8a571440)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1al4vq54gn97d8msjmfs3n46b5060lva-imlib2-1.5.0-bin/bin
patching script interpreter paths in /nix/store/1al4vq54gn97d8msjmfs3n46b5060lva-imlib2-1.5.0-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6f289az94vc4x6bv78k4rlx3r5gn6dx-imlib2-1.5.0/lib
patching script interpreter paths in /nix/store/m6f289az94vc4x6bv78k4rlx3r5gn6dx-imlib2-1.5.0
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7x3r30ngcwa0wvzgc1m5vhwwfhxm239-imlib2-1.5.0-dev/lib  /nix/store/j7x3r30ngcwa0wvzgc1m5vhwwfhxm239-imlib2-1.5.0-dev/bin
patching script interpreter paths in /nix/store/j7x3r30ngcwa0wvzgc1m5vhwwfhxm239-imlib2-1.5.0-dev
/nix/store/j7x3r30ngcwa0wvzgc1m5vhwwfhxm239-imlib2-1.5.0-dev/bin/imlib2-config: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/1al4vq54gn97d8msjmfs3n46b5060lva-imlib2-1.5.0-bin
```
