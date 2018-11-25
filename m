From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale: 1.0.3 -> 1.2.6
Date: Sun, 25 Nov 2018 21:46:26 +0000
Message-ID: <51046.c441476557@nixpkgs.nixlore.dev>
In-Reply-To: <51046@nixpkgs.nixlore.dev>
References: <51046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51046#issuecomment-441476557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51046&attempt_id=196330e3-3b2d-4287-b364-7519c9046ed0)

Attempted: vale

Partial log (click to expand)
```
shrinking /nix/store/c4fx37kk96cpmy85lg4gpxf9mff4zwik-vale-1.2.6-bin/bin/docs
cannot find section .dynamic
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c4fx37kk96cpmy85lg4gpxf9mff4zwik-vale-1.2.6-bin/bin
patching script interpreter paths in /nix/store/c4fx37kk96cpmy85lg4gpxf9mff4zwik-vale-1.2.6-bin
checking for references to /build in /nix/store/c4fx37kk96cpmy85lg4gpxf9mff4zwik-vale-1.2.6-bin...
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/c4fx37kk96cpmy85lg4gpxf9mff4zwik-vale-1.2.6-bin
```
