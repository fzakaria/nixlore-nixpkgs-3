From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Fri, 21 Apr 2017 13:17:08 +0000
Message-ID: <22014.c296187770@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-296187770
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tuomas Tynkkynen <notifications@github.com> writes:
> BTW, now that we have aarch64 builds on the official Hydra, I
> recommend the mainline kernel on aarch64 even more on the RPi3.

great, thank you!

> The images aren't currently being built by Hydra but here's a fairly
> recent one:
> https://www.cs.helsinki.fi/u/tmtynkky/sd-image-aarch64-linux.img

I copied the img to sd card and booted.  It hangs after the message
about loading the kernel.  Am I supposed to do something special for it
to start nixos?
