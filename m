From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sat, 26 Dec 2020 16:40:41 +0000
Message-ID: <63720.c751372970@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-751372970
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated a lot of firmware/linux packages in #107637. Reviews/testing appreciated! The Linux kernel at least built & ran on my Pi 4 (after ~12 hours of emulated-building).

Now that I have this working, my next project is going to be trying mainline Linux 5.10 on the Rpi4. According to https://github.com/lategoodbye/rpi-zero/issues/43 most of the main changes have been upstreamed, with the last ones being the GPU's V3D (VideoCore VI) driver, though the VC4 driver is mainlined.
