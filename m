From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.8.13 -> 1.8.14
Date: Wed, 03 Oct 2018 19:34:43 +0000
Message-ID: <47797.c426769865@nixpkgs.nixlore.dev>
In-Reply-To: <47797@nixpkgs.nixlore.dev>
References: <47797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47797#issuecomment-426769865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47797&attempt_id=1c36610f-4d09-41e6-b2e0-6ab22306f970)

Attempted: haproxy

Partial log (click to expand)
```
        install -m 644 doc/$x.txt "/nix/store/2g2lqlsm7iw3hh6zhjxblp3qkb5asamy-haproxy-1.8.14/doc/haproxy" ; \
done
post-installation fixup
moving /nix/store/2g2lqlsm7iw3hh6zhjxblp3qkb5asamy-haproxy-1.8.14/doc to /nix/store/2g2lqlsm7iw3hh6zhjxblp3qkb5asamy-haproxy-1.8.14/share/doc
gzipping man pages under /nix/store/2g2lqlsm7iw3hh6zhjxblp3qkb5asamy-haproxy-1.8.14/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2g2lqlsm7iw3hh6zhjxblp3qkb5asamy-haproxy-1.8.14/sbin
patching script interpreter paths in /nix/store/2g2lqlsm7iw3hh6zhjxblp3qkb5asamy-haproxy-1.8.14
moving /nix/store/2g2lqlsm7iw3hh6zhjxblp3qkb5asamy-haproxy-1.8.14/sbin/* to /nix/store/2g2lqlsm7iw3hh6zhjxblp3qkb5asamy-haproxy-1.8.14/bin
/nix/store/2g2lqlsm7iw3hh6zhjxblp3qkb5asamy-haproxy-1.8.14
```
