From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Tue, 12 Oct 2021 08:04:16 +0000
Message-ID: <23926.c940765285@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-940765285
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 That didn't work on my machine, it wouldn't recognise the second one.

You *should* be able to put kernels and initrds into a separate partition to your bootloader (at least with GRUB) but that didn't work for me either: https://github.com/NixOS/nixpkgs/issues/127727
