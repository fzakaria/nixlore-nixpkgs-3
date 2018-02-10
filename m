From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: bump copybuf, disable utmp/wtmp when not supported (musl)
Date: Sat, 10 Feb 2018 13:31:52 +0000
Message-ID: <34207.c364654234@nixpkgs.nixlore.dev>
In-Reply-To: <34207@nixpkgs.nixlore.dev>
References: <34207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34207#issuecomment-364654234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34207&attempt_id=0c8fbd79-c691-431f-987d-c54972985415)

Partial log (click to expand)
```
make: *** [Makefile:857: include/config/MARKER] Error 2
make: *** Waiting for unfinished jobs....
  GEN     include/usage_compressed.h
  GEN     include/applet_tables.h include/NUM_APPLETS.h
  GEN     include/applet_tables.h include/NUM_APPLETS.h
  HOSTCC  applets/usage_pod
  CC      applets/applets.o
  LD      applets/built-in.o
builder for '/nix/store/cp273ax3g7kalqlpij6i85glfjg982ns-busybox-1.28.0.drv' failed with exit code 2
error: build of '/nix/store/cp273ax3g7kalqlpij6i85glfjg982ns-busybox-1.28.0.drv' failed
```
