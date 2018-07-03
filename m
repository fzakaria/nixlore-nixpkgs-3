From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.4 -> 18.5
Date: Tue, 03 Jul 2018 21:55:31 +0000
Message-ID: <42946.c402303414@nixpkgs.nixlore.dev>
In-Reply-To: <42946@nixpkgs.nixlore.dev>
References: <42946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42946#issuecomment-402303414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42946&attempt_id=df23c67c-fe55-4842-92f9-3dbeaf2bdb6c)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ck9g40g2m3r08g352y9irj80cljn33rq-snd-18.5
shrinking /nix/store/ck9g40g2m3r08g352y9irj80cljn33rq-snd-18.5/bin/snd
gzipping man pages under /nix/store/ck9g40g2m3r08g352y9irj80cljn33rq-snd-18.5/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ck9g40g2m3r08g352y9irj80cljn33rq-snd-18.5/bin
patching script interpreter paths in /nix/store/ck9g40g2m3r08g352y9irj80cljn33rq-snd-18.5
checking for references to /build in /nix/store/ck9g40g2m3r08g352y9irj80cljn33rq-snd-18.5...
/nix/store/ck9g40g2m3r08g352y9irj80cljn33rq-snd-18.5
```
