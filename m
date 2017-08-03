From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoom-us: 2.0.91373.0502 -> 2.0.98253.0707, and minor cleanups
Date: Thu, 03 Aug 2017 09:00:05 +0000
Message-ID: <27892.c319911096@nixpkgs.nixlore.dev>
In-Reply-To: <27892@nixpkgs.nixlore.dev>
References: <27892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27892#issuecomment-319911096
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice cleenup! Tested, it works. Out of additional benefits, google login now works.

I got crash on first start, but subsequent starts didn't crash. I guess I had something wrong in `~/.zoom`
```
$ zoom-us                                                                                                                                                       
zoom started.                                                                                                                                                                                                   
[CZPClientLogMgr::LogClientEnvironment] [MacAddr: 84:16:F9:14:A3:A6][client: Linux][OS: NixOS 17.09.pre.1e1472e (Hummingbird)][Hardware: CPU Core:2 Frenquency:1.9 G Memory size:3391MB CPU Brand:AMD A8-7600 Radeon R7, 10 Compute Cores 4C+6G  ][Req ID: ]
Linux Client Version is 2.0.98253.0707
QSG_RENDER_LOOP is 
Graphics Card Info:: 
Zoom package arch is 64bit, runing OS arch is x86_64
AppIconMgr::systemDesktopName log Desktop Name: none+awesome                                                                                                                                                    
CSBConfUI::OnConfStatusChanged  UI_CMD_SHARE_READYSegmentation fault
```
