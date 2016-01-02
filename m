From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unrar license change added a non-free dependency to calibre
Date: Sat, 02 Jan 2016 16:25:12 +0000
Message-ID: <12091.c168403742@nixpkgs.nixlore.dev>
In-Reply-To: <12091@nixpkgs.nixlore.dev>
References: <12091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12091#issuecomment-168403742
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking through the source code of calibre, it includes (and builds) its own copy of unrar anyhow

So, just for clarity: it was always unfree but just not correctly marked as such? The wording makes it sound like a regression, when it's more like a fix/correction (albeit an unfortunate one).

> 1. Patch out unrar support from calibre, just like Debian does. This would keep calibre free.
> 2. Set calibre's license to unfreeRedistributable, just like unrar.

Or 3. Both: add an unrarSupport parameter (`false` by default) and set the licence accordingly.

Those wanting unrar support can build their own non-legally-distributable version in a few minutes, from the comfort of their own home.
