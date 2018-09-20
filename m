From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.4.1 -> 2.4.2
Date: Thu, 20 Sep 2018 12:03:17 +0000
Message-ID: <46965.c423157772@nixpkgs.nixlore.dev>
In-Reply-To: <46965@nixpkgs.nixlore.dev>
References: <46965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46965#issuecomment-423157772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46965&attempt_id=244f5644-d30e-4022-a262-325ebf32d504)

Attempted: smcroute

Partial log (click to expand)
```
shrinking /nix/store/ziqsrn4wmaaf8ylmsy5h9q8wbbqvhlh4-smcroute-2.4.2/sbin/smcroutectl
shrinking /nix/store/ziqsrn4wmaaf8ylmsy5h9q8wbbqvhlh4-smcroute-2.4.2/sbin/smcrouted
gzipping man pages under /nix/store/ziqsrn4wmaaf8ylmsy5h9q8wbbqvhlh4-smcroute-2.4.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ziqsrn4wmaaf8ylmsy5h9q8wbbqvhlh4-smcroute-2.4.2/lib  /nix/store/ziqsrn4wmaaf8ylmsy5h9q8wbbqvhlh4-smcroute-2.4.2/sbin
patching script interpreter paths in /nix/store/ziqsrn4wmaaf8ylmsy5h9q8wbbqvhlh4-smcroute-2.4.2
/nix/store/ziqsrn4wmaaf8ylmsy5h9q8wbbqvhlh4-smcroute-2.4.2/sbin/smcroute: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ziqsrn4wmaaf8ylmsy5h9q8wbbqvhlh4-smcroute-2.4.2...
moving /nix/store/ziqsrn4wmaaf8ylmsy5h9q8wbbqvhlh4-smcroute-2.4.2/sbin/* to /nix/store/ziqsrn4wmaaf8ylmsy5h9q8wbbqvhlh4-smcroute-2.4.2/bin
/nix/store/ziqsrn4wmaaf8ylmsy5h9q8wbbqvhlh4-smcroute-2.4.2
```
