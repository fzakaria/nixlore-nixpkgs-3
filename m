From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: VVVVVV
Date: Sun, 12 Jan 2020 10:53:18 +0000
Message-ID: <77519.c573402965@nixpkgs.nixlore.dev>
In-Reply-To: <77519@nixpkgs.nixlore.dev>
References: <77519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77519#issuecomment-573402965
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the VVVVVV Source Code License v1.0 disallows distribution for commercial advantage:

>  - You may not alter or redistribute this software in any manner that is primarily intended for or directed toward commercial advantage or private monetary compensation. This includes, but is not limited to, selling altered or unaltered versions of this software, or including advertisements of any kind in altered or unaltered versions of this software.

([deeplink](https://github.com/TerryCavanagh/VVVVVV/blame/f85622b7e95e8b63859e1f03eb900dec10f6ae5a/LICENSE.md#L13))

That doesn't seem to be in line with the Open Source Initiative's "Open Source Definition", particularly with section [1. Free Redistribution](https://opensource.org/osd#free-redistribution):

> The license shall not restrict any party from selling or giving away the software as a component of an aggregate software distribution containing programs from several different sources. The license shall not require a royalty or other fee for such sale.

I'm unsure what NixOS's conditions for classifying licenses are. Should the VVVVVV Source Code License v1.0 be considered unfree?
