From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Wed, 16 Feb 2022 17:18:52 +0000
Message-ID: <80936.c1041900563@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1041900563
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also found this interesting X log bit
```
[  6082.686] (II) AIGLX: Screen 0 is not DRI2 capable
[  6082.716] (EE) AIGLX error: dlopen of /run/opengl-driver/lib/dri/swrast_dri.so failed (/run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory)
[  6082.716] (EE) AIGLX error: unable to load driver swrast
[  6082.716] (EE) GLX: could not load software renderer
[  6082.716] (II) GLX: no usable GL providers found for screen 0
```
