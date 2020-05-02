From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: CONFIG_HIDRAW=y
Date: Sat, 02 May 2020 17:53:52 +0000
Message-ID: <86598.c622990887@nixpkgs.nixlore.dev>
In-Reply-To: <86598@nixpkgs.nixlore.dev>
References: <86598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86598#issuecomment-622990887
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like the build failed for linux_4_4. bummer :(

```
...
  LD      drivers/built-in.o
make[1]: *** [Makefile:152: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
...
builder for '/nix/store/6bb5vxp5q689r46x7dgd9pk1gd13w7l1-linux-4.4.220.drv' failed with exit code 2
```

only happened for the arm64 build, the x86 went ok. hum.
