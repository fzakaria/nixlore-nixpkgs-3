From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: init xf86-video-vboxvideo at 1.0.0
Date: Wed, 14 Nov 2018 20:35:17 +0000
Message-ID: <50280.c438808847@nixpkgs.nixlore.dev>
In-Reply-To: <50280@nixpkgs.nixlore.dev>
References: <50280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50280#issuecomment-438808847
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, [modesetting](https://linux.die.net/man/4/modesetting) is also a video driver of sorts that can draw on basic framebuffer.  But I haven't spent time configuring Xorg in years, so I'm very out of the loop.

```
[    13.108] (II) VBoxVideo: guest driver for VirtualBox: vbox
[    13.108] (II) modesetting: Driver for Modesetting Kernel Drivers: kms
[    13.111] (II) vboxvideo: kernel driver found, not loading.
[    13.112] (II) modeset(0): using drv /dev/dri/card0
```

I don't understand the "kernel driver found" part.

This PR didn't make anything worse for me, X worked before and after it.
