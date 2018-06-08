From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Fri, 08 Jun 2018 17:03:55 +0000
Message-ID: <41375.c395824254@nixpkgs.nixlore.dev>
In-Reply-To: <41375@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#issuecomment-395824254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41375&attempt_id=00658ddc-fdbd-47a9-9cb3-48a2da69c5a5)

Attempted: mosh, libutempter

Partial log (click to expand)
```
shrinking /nix/store/222b2kv4bxbf12w051xybnka1db7llyb-mosh-1.3.2/bin/mosh-server
shrinking /nix/store/222b2kv4bxbf12w051xybnka1db7llyb-mosh-1.3.2/bin/mosh-client
gzipping man pages under /nix/store/222b2kv4bxbf12w051xybnka1db7llyb-mosh-1.3.2/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/222b2kv4bxbf12w051xybnka1db7llyb-mosh-1.3.2/bin
patching script interpreter paths in /nix/store/222b2kv4bxbf12w051xybnka1db7llyb-mosh-1.3.2
/nix/store/222b2kv4bxbf12w051xybnka1db7llyb-mosh-1.3.2/bin/.mosh-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/ich2f3n52l6jhdsfhas93zqpkyss9cca-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/222b2kv4bxbf12w051xybnka1db7llyb-mosh-1.3.2...
/nix/store/222b2kv4bxbf12w051xybnka1db7llyb-mosh-1.3.2
/nix/store/gb6lmny3a4qbr5nwxah1wjjn7ij6z5qq-libutempter-1.1.6
```
