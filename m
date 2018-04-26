From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 18.3.0 -> 18.4.0
Date: Thu, 26 Apr 2018 06:42:19 +0000
Message-ID: <39522.c384530791@nixpkgs.nixlore.dev>
In-Reply-To: <39522@nixpkgs.nixlore.dev>
References: <39522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39522#issuecomment-384530791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39522&attempt_id=3ae27a9b-8564-4415-a7bf-cbd7229ad188)

Attempted: smplayer

Partial log (click to expand)
```
shrinking /nix/store/yqk40mg3pkmk78mq892bkackil33lx3h-smplayer-18.4.0/bin/simple_web_server
shrinking /nix/store/yqk40mg3pkmk78mq892bkackil33lx3h-smplayer-18.4.0/bin/smplayer
gzipping man pages under /nix/store/yqk40mg3pkmk78mq892bkackil33lx3h-smplayer-18.4.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yqk40mg3pkmk78mq892bkackil33lx3h-smplayer-18.4.0/bin
patching script interpreter paths in /nix/store/yqk40mg3pkmk78mq892bkackil33lx3h-smplayer-18.4.0
checking for references to /build in /nix/store/yqk40mg3pkmk78mq892bkackil33lx3h-smplayer-18.4.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/yqk40mg3pkmk78mq892bkackil33lx3h-smplayer-18.4.0
```
