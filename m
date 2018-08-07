From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [rdy]iproute: allow to load ebpf programs
Date: Tue, 07 Aug 2018 18:39:35 +0000
Message-ID: <44598.c411159057@nixpkgs.nixlore.dev>
In-Reply-To: <44598@nixpkgs.nixlore.dev>
References: <44598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44598#issuecomment-411159057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44598&attempt_id=ef6e6fc3-5af0-44c1-89eb-dc8680940880)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/j4nms43ykr7pncx1dyg2im9nwd50cl4h-iproute2-4.17.0/sbin/tc
shrinking /nix/store/j4nms43ykr7pncx1dyg2im9nwd50cl4h-iproute2-4.17.0/sbin/rtmon
shrinking /nix/store/j4nms43ykr7pncx1dyg2im9nwd50cl4h-iproute2-4.17.0/sbin/ip
gzipping man pages under /nix/store/j4nms43ykr7pncx1dyg2im9nwd50cl4h-iproute2-4.17.0/share/man/
strip is /nix/store/k8p81w07kmi2rx1fms516kd28h058wk6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j4nms43ykr7pncx1dyg2im9nwd50cl4h-iproute2-4.17.0/lib  /nix/store/j4nms43ykr7pncx1dyg2im9nwd50cl4h-iproute2-4.17.0/sbin
patching script interpreter paths in /nix/store/j4nms43ykr7pncx1dyg2im9nwd50cl4h-iproute2-4.17.0
checking for references to /build in /nix/store/j4nms43ykr7pncx1dyg2im9nwd50cl4h-iproute2-4.17.0...
moving /nix/store/j4nms43ykr7pncx1dyg2im9nwd50cl4h-iproute2-4.17.0/sbin/* to /nix/store/j4nms43ykr7pncx1dyg2im9nwd50cl4h-iproute2-4.17.0/bin
/nix/store/j4nms43ykr7pncx1dyg2im9nwd50cl4h-iproute2-4.17.0
```
