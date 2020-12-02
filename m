From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rock64 SD image support
Date: Wed, 02 Dec 2020 08:11:09 +0000
Message-ID: <35166.c737066710@nixpkgs.nixlore.dev>
In-Reply-To: <35166@nixpkgs.nixlore.dev>
References: <35166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35166#issuecomment-737066710
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw I maintain their kernel fork here:

https://nixos.wiki/wiki/NixOS_on_ARM/PINE64_ROCK64#Downstream_kernel

The mainline kernel still does not support usb3 and hdmi sound, which this kernel does.
One can also remaster existing aarch64 installers with this repo: https://github.com/Mic92/nixos-aarch64-images
