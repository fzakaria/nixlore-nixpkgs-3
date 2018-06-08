From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 3.13.0 -> 3.15.0
Date: Fri, 08 Jun 2018 05:44:27 +0000
Message-ID: <41656.c395654134@nixpkgs.nixlore.dev>
In-Reply-To: <41656@nixpkgs.nixlore.dev>
References: <41656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41656#issuecomment-395654134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41656&attempt_id=d41b9a8c-3c8b-4fa0-bac4-a8c77348ab41)

Attempted: wolfssl

Partial log (click to expand)
```
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ql814f840jbn9g9i0wn38jpdlpcsv06f-wolfssl-3.15.0-dev/lib  /nix/store/ql814f840jbn9g9i0wn38jpdlpcsv06f-wolfssl-3.15.0-dev/bin
patching script interpreter paths in /nix/store/ql814f840jbn9g9i0wn38jpdlpcsv06f-wolfssl-3.15.0-dev
/nix/store/ql814f840jbn9g9i0wn38jpdlpcsv06f-wolfssl-3.15.0-dev/bin/wolfssl-config: interpreter directive changed from " /bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/c4chj5mff894ds4wkpqgfj51v4ylz9z8-wolfssl-3.15.0-doc
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7fksb0ds2rk993w1ihwyibqlp0ib886-wolfssl-3.15.0-lib/lib
patching script interpreter paths in /nix/store/n7fksb0ds2rk993w1ihwyibqlp0ib886-wolfssl-3.15.0-lib
/nix/store/1v1wrkfybp0djhffhx3zdzpxpha0dh17-wolfssl-3.15.0
```
