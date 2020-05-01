From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 01 May 2020 15:00:05 +0000
Message-ID: <84117.c622422573@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-622422573
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great investigation work, I just looked into getting unicorn-emu updated. It's currently version 1.0.1, and 1.0.2 is still a release candidate. If you didn't know what Unicorn is,
> Unicorn is a lightweight, multi-platform, multi-architecture CPU emulator framework based on QEMU.

I imagine this is a pretty critical component of yuzu. The git submodule points to[ this fork](https://github.com/yuzu-emu/unicorn/tree/73f45735354396766a4bfb26d0b96b06e5cf31b2), which hasn't seen activity in years.

On a personal note, I recently ordered the parts for a PC upgrade from my ancient i7-3770 to a new shiny Ryzen 3600. I'm hoping for much faster compile times and decent speed while running and testing games on yuzu. I also preordered a Pine Phone and I'm interested in helping out with NixOS Mobile. :)
