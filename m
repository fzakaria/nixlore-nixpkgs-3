From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [grub] "set gfxmode=640x480" should become "set gfxmode=auto"
Date: Mon, 22 Jun 2015 15:12:39 +0000
Message-ID: <5514.c114147256@nixpkgs.nixlore.dev>
In-Reply-To: <5514@nixpkgs.nixlore.dev>
References: <5514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5514#issuecomment-114147256
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did notice a split-second slowing even on my 1366x768. But what to have as the default? We could have something like `GRUB_GFXMODE=1024x768,800x600,640x480`, but IMHO the point is that `auto` _should_ actually select a sane option itself...
