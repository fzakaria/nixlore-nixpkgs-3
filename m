From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Wed, 06 Jan 2016 17:37:35 +0000
Message-ID: <11740.c169399196@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-169399196
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this GPU driver switching works fine in general on NixOS. I'm using the proprietary nvidia drivers for years, even for various heavier use cases (steam and other games). The glxinfo+fglrx breakage may well be unrelated to this directly, IMHO.
