From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [rdy]iproute: allow to load ebpf programs
Date: Tue, 07 Aug 2018 09:52:40 +0000
Message-ID: <44598.c411001478@nixpkgs.nixlore.dev>
In-Reply-To: <44598@nixpkgs.nixlore.dev>
References: <44598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44598#issuecomment-411001478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44598&attempt_id=625fc75f-99fb-4149-b50d-7941693b4e7a)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/73qbjdzj16jmsxk4kzjxiz7hn98s8law-iproute2-4.17.0/sbin/tc
shrinking /nix/store/73qbjdzj16jmsxk4kzjxiz7hn98s8law-iproute2-4.17.0/sbin/rtmon
shrinking /nix/store/73qbjdzj16jmsxk4kzjxiz7hn98s8law-iproute2-4.17.0/sbin/ip
gzipping man pages under /nix/store/73qbjdzj16jmsxk4kzjxiz7hn98s8law-iproute2-4.17.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/73qbjdzj16jmsxk4kzjxiz7hn98s8law-iproute2-4.17.0/lib  /nix/store/73qbjdzj16jmsxk4kzjxiz7hn98s8law-iproute2-4.17.0/sbin
patching script interpreter paths in /nix/store/73qbjdzj16jmsxk4kzjxiz7hn98s8law-iproute2-4.17.0
checking for references to /build in /nix/store/73qbjdzj16jmsxk4kzjxiz7hn98s8law-iproute2-4.17.0...
moving /nix/store/73qbjdzj16jmsxk4kzjxiz7hn98s8law-iproute2-4.17.0/sbin/* to /nix/store/73qbjdzj16jmsxk4kzjxiz7hn98s8law-iproute2-4.17.0/bin
/nix/store/73qbjdzj16jmsxk4kzjxiz7hn98s8law-iproute2-4.17.0
```
