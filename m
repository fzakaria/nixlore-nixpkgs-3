From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Sun, 08 Sep 2019 11:54:17 +0000
Message-ID: <68265.c529195582@nixpkgs.nixlore.dev>
In-Reply-To: <68265@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-529195582
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems reasonable. I didn't look deep enough to realise the sd images were generic, I just did a `grep` for the firmware, and figured it'd be rpi specific (I also saw `sd-image-raspberrypi.nix`, but now I realise that is only for pi 0 and 1).

I agree that waiting for a mainline uboot probably makes sense, and an interim rpi4 specific sd card builder may make sense. I may look into how to do that next week.
