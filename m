From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Wed, 01 May 2019 16:39:39 +0000
Message-ID: <60422.c488336232@nixpkgs.nixlore.dev>
In-Reply-To: <60422@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#issuecomment-488336232
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I thought I'd compared the `.dts` files in both kernels and found them to be identical. And then compiled them to `.dtb` and found them to also be identical to `raspberrypifw` with the exception of the `__symbols__` section. But I'll check that again, and also try with a RPi kerne.
