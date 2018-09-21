From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.09.10 -> 2018.09.18
Date: Fri, 21 Sep 2018 21:28:36 +0000
Message-ID: <47151.c423675734@nixpkgs.nixlore.dev>
In-Reply-To: <47151@nixpkgs.nixlore.dev>
References: <47151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47151#issuecomment-423675734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47151&attempt_id=8e9573cf-79df-4543-9f63-7095d227427d)

Attempted: python36Packages.youtube-dl, python27Packages.youtube-dl, mpv

Partial log (click to expand)
```
shrinking /nix/store/ijc7ir7isnry3110ffjpm6n6vlwmkj4s-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/ijc7ir7isnry3110ffjpm6n6vlwmkj4s-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/ijc7ir7isnry3110ffjpm6n6vlwmkj4s-mpv-0.29.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ijc7ir7isnry3110ffjpm6n6vlwmkj4s-mpv-0.29.0/lib  /nix/store/ijc7ir7isnry3110ffjpm6n6vlwmkj4s-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/ijc7ir7isnry3110ffjpm6n6vlwmkj4s-mpv-0.29.0
checking for references to /build in /nix/store/ijc7ir7isnry3110ffjpm6n6vlwmkj4s-mpv-0.29.0...
/nix/store/jlmv1xiq9pap5y6q4i53gck1c6aynvbz-python3.6-youtube-dl-2018.09.18
/nix/store/9im07j9hx4kqh89p4b19jbss2vahv97n-python2.7-youtube-dl-2018.09.18
/nix/store/ijc7ir7isnry3110ffjpm6n6vlwmkj4s-mpv-0.29.0
```
