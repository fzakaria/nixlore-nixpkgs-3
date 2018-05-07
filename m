From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mydumper: 0.9.3 -> 0.9.5
Date: Mon, 07 May 2018 08:48:37 +0000
Message-ID: <40085.c387000836@nixpkgs.nixlore.dev>
In-Reply-To: <40085@nixpkgs.nixlore.dev>
References: <40085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40085#issuecomment-387000836
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40085&attempt_id=9f12bbb0-f383-4579-9790-333a422585c4)

Attempted: mydumper

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ssrqckiphmmzvawccxmnmsq08kkarr2v-mydumper-0.9.5
shrinking /nix/store/ssrqckiphmmzvawccxmnmsq08kkarr2v-mydumper-0.9.5/bin/myloader
shrinking /nix/store/ssrqckiphmmzvawccxmnmsq08kkarr2v-mydumper-0.9.5/bin/mydumper
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ssrqckiphmmzvawccxmnmsq08kkarr2v-mydumper-0.9.5/bin
patching script interpreter paths in /nix/store/ssrqckiphmmzvawccxmnmsq08kkarr2v-mydumper-0.9.5
checking for references to /build in /nix/store/ssrqckiphmmzvawccxmnmsq08kkarr2v-mydumper-0.9.5...
/nix/store/ssrqckiphmmzvawccxmnmsq08kkarr2v-mydumper-0.9.5
```
