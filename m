From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.8.13 -> 1.8.14
Date: Wed, 03 Oct 2018 19:35:11 +0000
Message-ID: <47797.c426770052@nixpkgs.nixlore.dev>
In-Reply-To: <47797@nixpkgs.nixlore.dev>
References: <47797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47797#issuecomment-426770052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47797&attempt_id=d36921e6-4470-4257-8346-21f71cebc668)

Attempted: haproxy

Partial log (click to expand)
```
moving /nix/store/30n0p12rqfn8bk3spgh7h9770s70ik5k-haproxy-1.8.14/doc to /nix/store/30n0p12rqfn8bk3spgh7h9770s70ik5k-haproxy-1.8.14/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/30n0p12rqfn8bk3spgh7h9770s70ik5k-haproxy-1.8.14
shrinking /nix/store/30n0p12rqfn8bk3spgh7h9770s70ik5k-haproxy-1.8.14/sbin/haproxy
gzipping man pages under /nix/store/30n0p12rqfn8bk3spgh7h9770s70ik5k-haproxy-1.8.14/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/30n0p12rqfn8bk3spgh7h9770s70ik5k-haproxy-1.8.14/sbin
patching script interpreter paths in /nix/store/30n0p12rqfn8bk3spgh7h9770s70ik5k-haproxy-1.8.14
checking for references to /build in /nix/store/30n0p12rqfn8bk3spgh7h9770s70ik5k-haproxy-1.8.14...
moving /nix/store/30n0p12rqfn8bk3spgh7h9770s70ik5k-haproxy-1.8.14/sbin/* to /nix/store/30n0p12rqfn8bk3spgh7h9770s70ik5k-haproxy-1.8.14/bin
/nix/store/30n0p12rqfn8bk3spgh7h9770s70ik5k-haproxy-1.8.14
```
