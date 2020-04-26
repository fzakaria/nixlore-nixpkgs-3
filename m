From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rock64: kernel for Rock64 and RockPro64 systems
Date: Sun, 26 Apr 2020 17:49:35 +0000
Message-ID: <86007.c619593973@nixpkgs.nixlore.dev>
In-Reply-To: <86007@nixpkgs.nixlore.dev>
References: <86007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86007#issuecomment-619593973
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a 5.5 kernel on my github that works.

Does it work with PCIe as well?

> Although it's a fairly popular board ..

I think  this could be moved to the `nixos-hardware` repository like it was suggested earlier. IMO it makes more sense and following the same logic I'd suggest moving also Raspberry Pi stuff to the same repo. There is just too much rpi-specific stuff (kernel etc.) in the nixpkgs repo.
