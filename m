From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Wed, 05 Sep 2018 00:49:40 +0000
Message-ID: <45708.c418563134@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-418563134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45708&attempt_id=457e996d-24a4-4f6b-bb42-9785257fdba3)

Attempted: boehmgc

Partial log (click to expand)
```
gzipping man pages under /nix/store/ns3c9gzz1y7b3rqi1bi7imrdx6rm4s5j-boehm-gc-7.6.8/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ns3c9gzz1y7b3rqi1bi7imrdx6rm4s5j-boehm-gc-7.6.8/lib
patching script interpreter paths in /nix/store/ns3c9gzz1y7b3rqi1bi7imrdx6rm4s5j-boehm-gc-7.6.8
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nwmgqf1vnpz7n91q9fnm5w5ihmjvj0z0-boehm-gc-7.6.8-dev/lib
patching script interpreter paths in /nix/store/nwmgqf1vnpz7n91q9fnm5w5ihmjvj0z0-boehm-gc-7.6.8-dev
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xa3drmnimkkcrcsqykwp84k4r7v5wl9h-boehm-gc-7.6.8-doc
/nix/store/ns3c9gzz1y7b3rqi1bi7imrdx6rm4s5j-boehm-gc-7.6.8
```
