From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build a mirror of cache.nixos.org or anything else to speed up nixos-install?
Date: Fri, 06 Jul 2018 09:45:34 +0000
Message-ID: <32659.c402985461@nixpkgs.nixlore.dev>
In-Reply-To: <32659@nixpkgs.nixlore.dev>
References: <32659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32659#issuecomment-402985461
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I suppose.

One way is to use an http(s) proxy, though you won't get speed-up on the _first_ download.   For example, last month I tried free CloudFlare's, but it's hacky as they assume you will redirect public DNS to their nameservers &ndash; still, it worked okay over plain http when I overrode DNS locally.

I expect I can divulge that over the long term you may expect changes around the CDN for cache.nixos.org, and I believe that will result in more consistent performance all over the world.
