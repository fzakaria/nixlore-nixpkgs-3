From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HiDPI support
Date: Wed, 13 Jan 2016 07:09:12 +0000
Message-ID: <12345.c171198344@nixpkgs.nixlore.dev>
In-Reply-To: <12345@nixpkgs.nixlore.dev>
References: <12345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12345#issuecomment-171198344
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd personally rather think this is mainly job of each desktop and framework (Qt, GTK+), or eventually each application. (Excuse me, but rendering at a lower resolution and scaling is as if you downgraded your display. Still, we could provide a nixos option for that.)

Using "KDE5" instead of KDE4 might also produce better results. Similarly, it might be difficult with GTK+2 stuff and other older toolkits.
