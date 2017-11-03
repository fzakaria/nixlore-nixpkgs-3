From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen flicker on boot with Nvidia proprietary graphics
Date: Fri, 03 Nov 2017 08:36:34 +0000
Message-ID: <30788.c341645660@nixpkgs.nixlore.dev>
In-Reply-To: <30788@nixpkgs.nixlore.dev>
References: <30788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30788#issuecomment-341645660
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current configuration for video is something like:

```
hardware.opengl.driSupport32Bit = true;
hardware.bumblebee.enable=true;
# services.xserver.videoDrivers=['nvidia']; # enabling it gives me problems
```
