From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.4.1 -> 2.4.2
Date: Thu, 20 Sep 2018 12:05:27 +0000
Message-ID: <46965.c423158360@nixpkgs.nixlore.dev>
In-Reply-To: <46965@nixpkgs.nixlore.dev>
References: <46965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46965#issuecomment-423158360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46965&attempt_id=eb0049f5-a9bc-4942-9b6a-3ae486f4fa4b)

Attempted: smcroute

Partial log (click to expand)
```
shrinking /nix/store/81axp2jzqp1q9wv3jd7b9i7q5yz92kcq-smcroute-2.4.2/sbin/smcroutectl
shrinking /nix/store/81axp2jzqp1q9wv3jd7b9i7q5yz92kcq-smcroute-2.4.2/sbin/smcrouted
gzipping man pages under /nix/store/81axp2jzqp1q9wv3jd7b9i7q5yz92kcq-smcroute-2.4.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/81axp2jzqp1q9wv3jd7b9i7q5yz92kcq-smcroute-2.4.2/lib  /nix/store/81axp2jzqp1q9wv3jd7b9i7q5yz92kcq-smcroute-2.4.2/sbin
patching script interpreter paths in /nix/store/81axp2jzqp1q9wv3jd7b9i7q5yz92kcq-smcroute-2.4.2
/nix/store/81axp2jzqp1q9wv3jd7b9i7q5yz92kcq-smcroute-2.4.2/sbin/smcroute: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/81axp2jzqp1q9wv3jd7b9i7q5yz92kcq-smcroute-2.4.2...
moving /nix/store/81axp2jzqp1q9wv3jd7b9i7q5yz92kcq-smcroute-2.4.2/sbin/* to /nix/store/81axp2jzqp1q9wv3jd7b9i7q5yz92kcq-smcroute-2.4.2/bin
/nix/store/81axp2jzqp1q9wv3jd7b9i7q5yz92kcq-smcroute-2.4.2
```
