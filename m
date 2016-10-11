From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox nixos guest missing 3D acceleration
Date: Tue, 11 Oct 2016 07:56:05 +0000
Message-ID: <18457.c252839349@nixpkgs.nixlore.dev>
In-Reply-To: <18457@nixpkgs.nixlore.dev>
References: <18457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-252839349
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, they are installed. I also made the guest nixos module put virtualbox_dri.so to /run/opengl-driver/lib/dri, but that did not help.

My X log only says:

```
vboxvideo: kernel driver found, not loading.
modeset(0): using drv /dev/dri/card0
...
AIGLX: Screen 0 is not DRI2 compatible
AIGLX: reverting to software rendering
```

I tried with 'modeset' in cmdline too, no difference.
