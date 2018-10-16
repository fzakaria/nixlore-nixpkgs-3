From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.5.1 -> 3.6.0
Date: Tue, 16 Oct 2018 04:52:42 +0000
Message-ID: <48510.c430100124@nixpkgs.nixlore.dev>
In-Reply-To: <48510@nixpkgs.nixlore.dev>
References: <48510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48510#issuecomment-430100124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48510&attempt_id=8c3c9aa7-592a-4e59-857c-d10c9bb6301d)

Attempted: gzdoom

Partial log (click to expand)
```
/build/source/build/gzdoom.pk3 contains 627 files (updated 627)
[100%] Built target gzdoom_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6yl4xcwjip3sdhghhrzs68r79bv20mzm-gzdoom-3.6.0
shrinking /nix/store/6yl4xcwjip3sdhghhrzs68r79bv20mzm-gzdoom-3.6.0/lib/gzdoom/gzdoom
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6yl4xcwjip3sdhghhrzs68r79bv20mzm-gzdoom-3.6.0/lib  /nix/store/6yl4xcwjip3sdhghhrzs68r79bv20mzm-gzdoom-3.6.0/bin
patching script interpreter paths in /nix/store/6yl4xcwjip3sdhghhrzs68r79bv20mzm-gzdoom-3.6.0
checking for references to /build in /nix/store/6yl4xcwjip3sdhghhrzs68r79bv20mzm-gzdoom-3.6.0...
```
