From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Thu, 27 Aug 2020 11:29:49 +0000
Message-ID: <79370.c681890766@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-681890766
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think it would be better to find the dts (device tree overlay source file) used to produce the dtbo and just template that.
> 
> I see. The overlay I am interested in is not open source so I don't think there is a dts... :/.

Found it - https://github.com/raspberrypi/linux/blob/rpi-5.4.y/arch/arm/boot/dts/overlays/allo-piano-dac-plus-pcm512x-audio-overlay.dts

Was looking for it yesterday but only found the `dtbo`.
