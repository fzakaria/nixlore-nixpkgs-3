From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Thu, 17 Dec 2015 08:59:21 +0000
Message-ID: <11740.c165387854@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-165387854
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know little about the proprietary ATI drivers in particular. From what you write, there seem to be some ugly hacks done, perhaps prone to break. You can test `ldd /run/opengl-driver/lib/dri/fglrx_dri.so` to find if that file links correctly at least.
