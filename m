From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boomerang: 2018-01-18 -> 2018-07-03
Date: Wed, 04 Jul 2018 02:16:25 +0000
Message-ID: <42965.c402343072@nixpkgs.nixlore.dev>
In-Reply-To: <42965@nixpkgs.nixlore.dev>
References: <42965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42965#issuecomment-402343072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42965&attempt_id=f32a0bc4-db65-4bee-9652-24af2c670621)

Attempted: boomerang

Partial log (click to expand)
```
shrinking /nix/store/4cia9503w0k66fmvi864qa0pb46b6jyz-boomerang-0.4.0-alpha-2018-07-03/lib/boomerang/plugins/loader/libboomerang-ExeLoader.so
shrinking /nix/store/4cia9503w0k66fmvi864qa0pb46b6jyz-boomerang-0.4.0-alpha-2018-07-03/lib/boomerang/plugins/loader/libboomerang-ElfLoader.so
shrinking /nix/store/4cia9503w0k66fmvi864qa0pb46b6jyz-boomerang-0.4.0-alpha-2018-07-03/bin/boomerang-gui
shrinking /nix/store/4cia9503w0k66fmvi864qa0pb46b6jyz-boomerang-0.4.0-alpha-2018-07-03/bin/boomerang-cli
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4cia9503w0k66fmvi864qa0pb46b6jyz-boomerang-0.4.0-alpha-2018-07-03/lib  /nix/store/4cia9503w0k66fmvi864qa0pb46b6jyz-boomerang-0.4.0-alpha-2018-07-03/bin
patching script interpreter paths in /nix/store/4cia9503w0k66fmvi864qa0pb46b6jyz-boomerang-0.4.0-alpha-2018-07-03
checking for references to /build in /nix/store/4cia9503w0k66fmvi864qa0pb46b6jyz-boomerang-0.4.0-alpha-2018-07-03...
postPatchMkspecs
/nix/store/4cia9503w0k66fmvi864qa0pb46b6jyz-boomerang-0.4.0-alpha-2018-07-03
```
