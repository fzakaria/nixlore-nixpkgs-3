From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.6.0 -> 0.6.1
Date: Mon, 24 Sep 2018 18:31:50 +0000
Message-ID: <47286.c424078234@nixpkgs.nixlore.dev>
In-Reply-To: <47286@nixpkgs.nixlore.dev>
References: <47286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47286#issuecomment-424078234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47286&attempt_id=d2945df4-bf7d-4078-a889-31de808acc35)

Attempted: clightning

Partial log (click to expand)
```
shrinking /nix/store/3vs62hd7n5qkmm14dmb4wqllvi9lal6c-clightning-0.6.1/libexec/c-lightning/lightning_connectd
shrinking /nix/store/3vs62hd7n5qkmm14dmb4wqllvi9lal6c-clightning-0.6.1/libexec/c-lightning/lightning_gossipd
shrinking /nix/store/3vs62hd7n5qkmm14dmb4wqllvi9lal6c-clightning-0.6.1/bin/lightningd
shrinking /nix/store/3vs62hd7n5qkmm14dmb4wqllvi9lal6c-clightning-0.6.1/bin/lightning-cli
gzipping man pages under /nix/store/3vs62hd7n5qkmm14dmb4wqllvi9lal6c-clightning-0.6.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3vs62hd7n5qkmm14dmb4wqllvi9lal6c-clightning-0.6.1/libexec  /nix/store/3vs62hd7n5qkmm14dmb4wqllvi9lal6c-clightning-0.6.1/bin
patching script interpreter paths in /nix/store/3vs62hd7n5qkmm14dmb4wqllvi9lal6c-clightning-0.6.1
checking for references to /build in /nix/store/3vs62hd7n5qkmm14dmb4wqllvi9lal6c-clightning-0.6.1...
/nix/store/3vs62hd7n5qkmm14dmb4wqllvi9lal6c-clightning-0.6.1
```
