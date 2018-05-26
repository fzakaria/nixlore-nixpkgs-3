From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Sat, 26 May 2018 01:45:58 +0000
Message-ID: <41009.c392226684@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-392226684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=dfa27705-c25e-4130-bd22-992c8c165dfd)

Attempted: gimp, okteta

The following builds were skipped because they don't evaluate on aarch64-linux: atlassian-cli, renoise, simgrid, yuicompressor

Partial log (click to expand)
```
shrinking /nix/store/rjz10wip1gacmyqpqhh9ddjw5yamw096-okteta-17.12.3/lib/libkasten3gui.so.0.3.0
shrinking /nix/store/rjz10wip1gacmyqpqhh9ddjw5yamw096-okteta-17.12.3/lib/libkasten3core.so.0.3.0
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rjz10wip1gacmyqpqhh9ddjw5yamw096-okteta-17.12.3/lib  /nix/store/rjz10wip1gacmyqpqhh9ddjw5yamw096-okteta-17.12.3/bin
patching script interpreter paths in /nix/store/rjz10wip1gacmyqpqhh9ddjw5yamw096-okteta-17.12.3
/nix/store/rjz10wip1gacmyqpqhh9ddjw5yamw096-okteta-17.12.3/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rjz10wip1gacmyqpqhh9ddjw5yamw096-okteta-17.12.3...
postPatchMkspecs
postPatchMkspecs
[31;1merror:[0m build of '/nix/store/kscydi9991bq48pnp3vig23v9ljhb9xq-gimp-2.10.2.drv' failed
```
