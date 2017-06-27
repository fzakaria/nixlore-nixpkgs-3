From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `zoom-us` fixes
Date: Tue, 27 Jun 2017 20:33:05 +0000
Message-ID: <26596.c311476767@nixpkgs.nixlore.dev>
In-Reply-To: <26596@nixpkgs.nixlore.dev>
References: <26596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26596#issuecomment-311476767
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebooting with `"nouveau"` results in `zoom-us` launching successfully:

```
zoom started.
libGL: screen 0 does not appear to be DRI2 capable
libGL: OpenDriver: trying /run/opengl-driver/lib/dri/tls/swrast_dri.so
libGL: OpenDriver: trying /run/opengl-driver/lib/dri/swrast_dri.so
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/cstrahan/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/cstrahan/.drirc: No such file or directory.
[CZPClientLogMgr::LogClientEnvironment] [MacAddr: XX:XX:XX:XX:XX:XX][client: Linux][OS: NixOS 17.09.git.f3aa499 (Hummingbird)][Hardware: CPU Core:6 Frenquency:3.79995 G Memory size:128856MB CPU Brand:Intel(R) Core(TM) i7-6850K CPU @ 3.60GHz][Req ID: ]
Linux Client Version is 2.0.91373.0502
QSG_RENDER_LOOP is
Graphics Card Info:: 01:00.0 VGA compatible controller: NVIDIA Corporation GP104 [GeForce GTX 1080] (rev a1)
Zoom package arch is 64bit, runing OS arch is x86_64
AppIconMgr::systemDesktopName log Desktop Name:
```
