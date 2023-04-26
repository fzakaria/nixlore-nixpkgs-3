From: "wapcrazut" <wapcrazut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Wed, 26 Apr 2023 08:08:27 +0000
Message-ID: <36392.c1522970268@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-1522970268
X-GitHub-Login: wapcrazut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, it happens after suspending the laptop for more than some hours.

Software
- Ubuntu 22.04.2 LTS
- Kernel 5.19.0-40-generic
- Nvidia driver 470 (proprietary)

Hardware 
- Dell XPS15 9510
- Intel i7 11th Gen
- Nvidia GA107M

As a side note, this started to happen once I switched to the proprietary Nvidia driver, with the X.Org X server this does not happen.
