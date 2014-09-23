From: "ibeex" <ibeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add Darwin as supported platform for ffmpeg 2.x.nix
Date: Tue, 23 Sep 2014 08:17:46 +0000
Message-ID: <4117.c56488334@nixpkgs.nixlore.dev>
In-Reply-To: <4117@nixpkgs.nixlore.dev>
References: <4117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4117#issuecomment-56488334
X-GitHub-Login: ibeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after adding `false` building starts, but then libvpx fails,

```
make[1]: *** [vp9/common/x86/vp9_loopfilter_intrin_avx2.c.o] Error 1 
make: *** [.DEFAULT] Error 2
builder for ‘/nix/store/vp54pjxr8gsxkjqyyai35y20qx08jrrw-libvpx-1.3.0.drv’ failed with exit code 2
error: build of ‘/nix/store/vp54pjxr8gsxkjqyyai35y20qx08jrrw-libvpx-1.3.0.drv’ failed
```
