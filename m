From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra.xf86videodummy: init at 0.3.8
Date: Mon, 01 Oct 2018 19:12:51 +0000
Message-ID: <43562.c426027862@nixpkgs.nixlore.dev>
In-Reply-To: <43562@nixpkgs.nixlore.dev>
References: <43562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43562#issuecomment-426027862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43562&attempt_id=724302b8-ba2f-4694-af78-2ee9ce70f78a)

Attempted: xpra.xf86videodummy

Partial log (click to expand)
```
make[1]: Leaving directory '/build/xf86-video-dummy-0.3.8'
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iys8bjmlk0mq3bx5715jynb19pmsjzac-xpra-xf86videodummy-0.3.8-1
shrinking /nix/store/iys8bjmlk0mq3bx5715jynb19pmsjzac-xpra-xf86videodummy-0.3.8-1/lib/xorg/modules/drivers/dummy_drv.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iys8bjmlk0mq3bx5715jynb19pmsjzac-xpra-xf86videodummy-0.3.8-1/lib
patching script interpreter paths in /nix/store/iys8bjmlk0mq3bx5715jynb19pmsjzac-xpra-xf86videodummy-0.3.8-1
checking for references to /build in /nix/store/iys8bjmlk0mq3bx5715jynb19pmsjzac-xpra-xf86videodummy-0.3.8-1...
/nix/store/iys8bjmlk0mq3bx5715jynb19pmsjzac-xpra-xf86videodummy-0.3.8-1
```
