From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom is broken in master
Date: Mon, 21 May 2018 23:27:00 +0000
Message-ID: <40776.c390813409@nixpkgs.nixlore.dev>
In-Reply-To: <40776@nixpkgs.nixlore.dev>
References: <40776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40776#issuecomment-390813409
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me via `nix build -f . zoom-us && ./result/bin/zoom-us`. I'm using nvidia and also get this on startup:
```
sh: /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6: version `GLIBC_2.27' not found (required by /nix/store/fycm4swi722vz4l5ckpqrd4nfzj6av79-v4l-utils-1.12.3/lib/libv4l2.so.0)
zoom started.
[CZPClientLogMgr::LogClientEnvironment] [MacAddr: D8:50:E4:DC:C2:52][client: Linux][OS: NixOS 18.03.132336.ef74cafd3e5 (Impala)][Hardware: CPU Core:8 Frenquency:3.5 G Memory size:32047MB CPU Brand:Intel(R) Core(TM) i7-4771 CPU @ 3.50GHz GPU Brand:][Req ID: ]
Linux Client Version is 2.0.123200.0405
QSG_RENDER_LOOP is 
XDG_CURRENT_DESKTOP = ;   GDMSESSION = 
Graphics Card Info:: 
Zoom package arch is 64bit, runing OS arch is x86_64
AppIconMgr::systemDesktopName log Desktop Name:  
qrc:/qml/PreMeeting.qml:117: TypeError: Cannot read property of null
qrc:/qml/PreMeeting.qml:128: TypeError: Cannot read property of null
qrc:/qml/PreMeeting.qml:117: TypeError: Cannot read property of null
qrc:/qml/PreMeeting.qml:128: TypeError: Cannot read property of null
Error: Send error, 22 Invalid argument
Error: Send error, 22 Invalid argument
Error: Send error, 22 Invalid argument
```
