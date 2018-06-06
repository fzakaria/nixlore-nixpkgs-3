From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdns: 1.4.1 -> 1.4.2
Date: Wed, 06 Jun 2018 20:03:08 +0000
Message-ID: <41595.c395195569@nixpkgs.nixlore.dev>
In-Reply-To: <41595@nixpkgs.nixlore.dev>
References: <41595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41595#issuecomment-395195569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41595&attempt_id=a0c4065d-baba-4891-93e3-ee41702d1e1b)

Attempted: getdns, stubby

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-stubby-0.2.3.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/gjlbnydzm0lg90740927izbw90nnahlr-stubby-0.2.3/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gjlbnydzm0lg90740927izbw90nnahlr-stubby-0.2.3/bin  /nix/store/gjlbnydzm0lg90740927izbw90nnahlr-stubby-0.2.3/sbin
patching script interpreter paths in /nix/store/gjlbnydzm0lg90740927izbw90nnahlr-stubby-0.2.3
/nix/store/gjlbnydzm0lg90740927izbw90nnahlr-stubby-0.2.3/sbin/stubby-setdns-macos.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
moving /nix/store/gjlbnydzm0lg90740927izbw90nnahlr-stubby-0.2.3/sbin/* to /nix/store/gjlbnydzm0lg90740927izbw90nnahlr-stubby-0.2.3/bin
/nix/store/35bjz5vfdjjds3sgkxxppmy7vc67i4l4-getdns-1.4.2
/nix/store/gjlbnydzm0lg90740927izbw90nnahlr-stubby-0.2.3
```
