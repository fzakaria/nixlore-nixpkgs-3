From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TBS: fix modules
Date: Mon, 01 Oct 2018 22:48:25 +0000
Message-ID: <47596.c426089584@nixpkgs.nixlore.dev>
In-Reply-To: <47596@nixpkgs.nixlore.dev>
References: <47596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47596#issuecomment-426089584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47596&attempt_id=04aa7dc3-809a-43d7-a593-46a517e4b8ef)

Attempted: linuxPackages.tbs

The following builds were skipped because they don't evaluate on x86_64-linux: linuxPackages_latest.tbs

Partial log (click to expand)
```
  LD [M]  /build/media_build/v4l/rc-azurewave-ad-tu700.ko
  CC      /build/media_build/v4l/rc-behold-columbus.mod.o
  LD [M]  /build/media_build/v4l/rc-behold-columbus.ko
  CC      /build/media_build/v4l/rc-behold.mod.o
  LD [M]  /build/media_build/v4l/rc-behold.ko
  CC      /build/media_build/v4l/rc-budget-ci-old.mod.o
  LD [M]  /build/media_build/v4l/rc-budget-ci-old.ko
  CC      /build/media_build/v4l/rc-cec.mod.o
building of '/nix/store/f1pwa1fadxa8391px63qj7sqczm64m45-tbs-2018.04.18-4.14.73.drv' timed out after 3600 seconds
error: build of '/nix/store/f1pwa1fadxa8391px63qj7sqczm64m45-tbs-2018.04.18-4.14.73.drv' failed
```
