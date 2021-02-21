From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 21 Feb 2021 17:48:12 +0000
Message-ID: <63720.c782896255@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-782896255
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can boot from usb easily enough, but only if I maintain MBR partitioning.  
...which is bad for me since I wanted to use two 4TB drives for NAS and other stuff, and MBR only supports 2TB max.

Details on what I tried to convert MBR->GPT: https://discourse.nixos.org/t/rpi4-usb-boot-gpt/11440

Basically I think it reaches u-boot which does not find what it needs and tries network boot only. I have no experience on that unfortunately. Suggestions (should I open a different ticket?)?
