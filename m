From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.8.9 -> 1.8.13
Date: Sun, 05 Aug 2018 14:34:56 +0000
Message-ID: <44487.c410524248@nixpkgs.nixlore.dev>
In-Reply-To: <44487@nixpkgs.nixlore.dev>
References: <44487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44487#issuecomment-410524248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44487&attempt_id=a5a1a415-9f7b-4dc2-b4c6-bbfc6866fe7e)

Attempted: haproxy

Partial log (click to expand)
```
        install -m 644 doc/$x.txt "/nix/store/2ixssd069h796db0biscph31kn8l2p40-haproxy-1.8.13/doc/haproxy" ; \
done
post-installation fixup
moving /nix/store/2ixssd069h796db0biscph31kn8l2p40-haproxy-1.8.13/doc to /nix/store/2ixssd069h796db0biscph31kn8l2p40-haproxy-1.8.13/share/doc
gzipping man pages under /nix/store/2ixssd069h796db0biscph31kn8l2p40-haproxy-1.8.13/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ixssd069h796db0biscph31kn8l2p40-haproxy-1.8.13/sbin
patching script interpreter paths in /nix/store/2ixssd069h796db0biscph31kn8l2p40-haproxy-1.8.13
moving /nix/store/2ixssd069h796db0biscph31kn8l2p40-haproxy-1.8.13/sbin/* to /nix/store/2ixssd069h796db0biscph31kn8l2p40-haproxy-1.8.13/bin
/nix/store/2ixssd069h796db0biscph31kn8l2p40-haproxy-1.8.13
```
