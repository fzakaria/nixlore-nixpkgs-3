From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry pi 3: change governor and dynamic cpu frequence scaling
Date: Sat, 17 Nov 2018 13:28:58 +0000
Message-ID: <43450.c439617029@nixpkgs.nixlore.dev>
In-Reply-To: <43450@nixpkgs.nixlore.dev>
References: <43450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43450#issuecomment-439617029
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the mainline kernel does not support cpufreq for the RPi, see [this thread](https://github.com/raspberrypi/linux/issues/1918) for discussion upstream. It's probably possible to use the raspbian kernel with nixos, but I haven't tried.
