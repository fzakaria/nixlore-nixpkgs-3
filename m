From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 14:46:28 +0000
Message-ID: <12668.c176790470@nixpkgs.nixlore.dev>
In-Reply-To: <12668@nixpkgs.nixlore.dev>
References: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668#issuecomment-176790470
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using any CJK, just a few more font packages, and the cache is regenerated relatively quickly when I clean it. (<6 seconds with old 2.4 GHz core i3 notebook, just in-place run of `fc-cache` after removing the cache manually. I also get a larger cache, ~1.3 MB.)
