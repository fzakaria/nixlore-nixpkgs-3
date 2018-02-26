From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: 1.4.1 -> 1.4.2
Date: Mon, 26 Feb 2018 07:37:50 +0000
Message-ID: <35606.c368414283@nixpkgs.nixlore.dev>
In-Reply-To: <35606@nixpkgs.nixlore.dev>
References: <35606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35606#issuecomment-368414283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35606&attempt_id=793a01ab-d37b-4b27-a3d2-edd52ea048b4)

Partial log (click to expand)
```
shrinking /nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2/lib/libdsocks.so
shrinking /nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2/lib/libsocks.so.0.1.1
gzipping man pages under /nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2/lib  /nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2/bin  /nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2/sbin
patching script interpreter paths in /nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2
/nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2/bin/socksify: interpreter directive changed from "/bin/sh -" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -"
checking for references to /build in /nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2...
moving /nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2/sbin/* to /nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2/bin
/nix/store/kddnd27vrpzj12z9q9h5fhvzqhzyklvy-dante-1.4.2
```
