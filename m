From: "ScarletHg" <ScarletHg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Wed, 26 Jun 2019 12:20:11 +0000
Message-ID: <63720.c505850676@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-505850676
X-GitHub-Login: ScarletHg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the work in getting the Pi 4B to at least boot (without hacks) I've scoped out so far is upstream (U-Boot, Linux kernel).

I'm going to see how far I can get in bringing up U-Boot in my spare time but I don't have too much time to devote to it until Sunday. No promises at this stage.

Otherwise, version bumps on Raspberry Pi related packages seem to be the near-term way forwards (in particular, `raspberrypifw` and `linux_rpi`). Then until mainline Linux supports the Pi4B we can at least build images that boot by selecting the `linux_rpi` kernel.

Extremely excited about the new OSS video firmware though.
