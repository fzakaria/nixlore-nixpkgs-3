From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 15 Nov 2020 16:17:38 +0000
Message-ID: <63720.c727595458@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-727595458
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently trying to get a RPi 4 8Gb working with NixOS and have some problems with the GPU Setup. I tried to follow the wiki: https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi_4#With_GPU, but since #79370 the way to load the overlay changed.
What I already tried:
- just removing the base option, like in https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-695332599
  but than the GPU is not found
- loading the overlay manually with dtoverlay, but that fails. This causes me to think, that maybe the base dtree is the wrong one. Is there still a way to use the base dtree from raspberrypifw?

Does anyone have an idea, how I could test this further or what I can try to get around this issue?
