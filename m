From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: 1.7.1 -> 1.7.2
Date: Fri, 15 Jun 2018 00:59:53 +0000
Message-ID: <42049.c397482521@nixpkgs.nixlore.dev>
In-Reply-To: <42049@nixpkgs.nixlore.dev>
References: <42049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42049#issuecomment-397482521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42049&attempt_id=79974773-1e04-4b21-84da-1ff57919f696)

Attempted: pass

Partial log (click to expand)
```
install: creating directory '/nix/store/ww3h6irsi3840p1y4isd4zbqk2d7hqy7-password-store-1.7.2/lib/password-store/extensions'
install: creating directory '/nix/store/ww3h6irsi3840p1y4isd4zbqk2d7hqy7-password-store-1.7.2/bin/'
'src/.pass' -> '/nix/store/ww3h6irsi3840p1y4isd4zbqk2d7hqy7-password-store-1.7.2/bin/pass'
post-installation fixup
gzipping man pages under /nix/store/ww3h6irsi3840p1y4isd4zbqk2d7hqy7-password-store-1.7.2/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ww3h6irsi3840p1y4isd4zbqk2d7hqy7-password-store-1.7.2/lib  /nix/store/ww3h6irsi3840p1y4isd4zbqk2d7hqy7-password-store-1.7.2/bin
patching script interpreter paths in /nix/store/ww3h6irsi3840p1y4isd4zbqk2d7hqy7-password-store-1.7.2
/nix/store/ww3h6irsi3840p1y4isd4zbqk2d7hqy7-password-store-1.7.2/bin/pass: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/ww3h6irsi3840p1y4isd4zbqk2d7hqy7-password-store-1.7.2
```
