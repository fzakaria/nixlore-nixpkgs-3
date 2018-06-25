From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: init at 0.6
Date: Mon, 25 Jun 2018 19:39:06 +0000
Message-ID: <42582.c400070681@nixpkgs.nixlore.dev>
In-Reply-To: <42582@nixpkgs.nixlore.dev>
References: <42582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42582#issuecomment-400070681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42582&attempt_id=8b99fd74-e5b8-4592-bc44-d0e513ca3321)

Attempted: clightning

Partial log (click to expand)
```
shrinking /nix/store/k4xf2s6iajz1vwiy8r4j7632v23w0m3q-clightning-0.6/libexec/c-lightning/lightning_closingd
shrinking /nix/store/k4xf2s6iajz1vwiy8r4j7632v23w0m3q-clightning-0.6/libexec/c-lightning/lightning_channeld
shrinking /nix/store/k4xf2s6iajz1vwiy8r4j7632v23w0m3q-clightning-0.6/bin/lightningd
shrinking /nix/store/k4xf2s6iajz1vwiy8r4j7632v23w0m3q-clightning-0.6/bin/lightning-cli
gzipping man pages under /nix/store/k4xf2s6iajz1vwiy8r4j7632v23w0m3q-clightning-0.6/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4xf2s6iajz1vwiy8r4j7632v23w0m3q-clightning-0.6/libexec  /nix/store/k4xf2s6iajz1vwiy8r4j7632v23w0m3q-clightning-0.6/bin
patching script interpreter paths in /nix/store/k4xf2s6iajz1vwiy8r4j7632v23w0m3q-clightning-0.6
checking for references to /build in /nix/store/k4xf2s6iajz1vwiy8r4j7632v23w0m3q-clightning-0.6...
/nix/store/k4xf2s6iajz1vwiy8r4j7632v23w0m3q-clightning-0.6
```
