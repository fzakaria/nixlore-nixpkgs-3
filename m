From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Fri, 28 May 2021 13:41:57 +0000
Message-ID: <82455.c850428461@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-850428461
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your response and detailed instructions!

I changed the kernel to the `_rpi3` as you noted, and after a `nixos-rebuild switch` I get boot text and then a blank screen and no SSH access (ethernet, never shows up on my network, so I don't think it's just HDMI). ¯\\_(ツ)_/¯

Maybe I'll try to find a new SD card image and try that method.
