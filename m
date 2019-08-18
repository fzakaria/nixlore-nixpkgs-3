From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image: Increase default firmware partition size
Date: Sun, 18 Aug 2019 22:06:53 +0000
Message-ID: <66850.c522360009@nixpkgs.nixlore.dev>
In-Reply-To: <66850@nixpkgs.nixlore.dev>
References: <66850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66850#issuecomment-522360009
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may be possible to actually reduce the number of files included instead

This is an additional idea, which can be done later, is to filter the non-64 bit files from the aarch64 build, e.g. the rpi1 specific files.

The raspberry pi 2 files could be removed, _if_ the 64 bit variant of the raspberry pi 2 doesn't use them when booted in 64 bit mode.
