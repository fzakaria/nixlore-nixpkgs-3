From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsecurity: Kernel version mismatch
Date: Fri, 01 Aug 2014 14:49:18 +0000
Message-ID: <3427.c50892826@nixpkgs.nixlore.dev>
In-Reply-To: <3427@nixpkgs.nixlore.dev>
References: <3427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3427#issuecomment-50892826
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK release-14.04 doesn't even contain the complex patches that allow packages work on a grsecurity-enabled kernel (pax-marking, etc.). They're considered too disruptive for inclusion in the stable release, I believe.
