From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvisio: 0.1.3 -> 0.1.6
Date: Fri, 30 Mar 2018 02:25:31 +0000
Message-ID: <38088.c377427640@nixpkgs.nixlore.dev>
In-Reply-To: <38088@nixpkgs.nixlore.dev>
References: <38088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38088#issuecomment-377427640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38088&attempt_id=ef01b173-50a6-41eb-a466-8c895ceab93a)

Attempted: libvisio

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/mkdir -p '/nix/store/q0jm3dy8gw627kiik246i26ar2aq47s9-libvisio-0.1.6/lib/pkgconfig'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 libvisio-0.1.pc '/nix/store/q0jm3dy8gw627kiik246i26ar2aq47s9-libvisio-0.1.6/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libvisio-0.1.6.drv-0/libvisio-0.1.6'
make[1]: Leaving directory '/private/tmp/nix-build-libvisio-0.1.6.drv-0/libvisio-0.1.6'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q0jm3dy8gw627kiik246i26ar2aq47s9-libvisio-0.1.6/lib  /nix/store/q0jm3dy8gw627kiik246i26ar2aq47s9-libvisio-0.1.6/bin
patching script interpreter paths in /nix/store/q0jm3dy8gw627kiik246i26ar2aq47s9-libvisio-0.1.6
/nix/store/q0jm3dy8gw627kiik246i26ar2aq47s9-libvisio-0.1.6
```
