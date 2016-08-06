From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa's vdpau is broken
Date: Sat, 06 Aug 2016 13:38:03 +0000
Message-ID: <17559.c238023703@nixpkgs.nixlore.dev>
In-Reply-To: <17559@nixpkgs.nixlore.dev>
References: <17559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17559#issuecomment-238023703
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ DISPLAY=:0 vainfo
libva info: VA-API version 0.39.0
libva info: va_getDriverName() returns 0
libva info: Trying to open /run/opengl-driver/lib/dri/r600_drv_video.so
```

```
$ ls /run/opengl-driver/lib/dri/r*
r200_dri.so      r300_dri.so      r600_dri.so      radeon_dri.so    radeonsi_dri.so  
```

does the vainfo and vdpauinfo tools refer to the wrong files?
