From: "goetzst" <goetzst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipse: cleanup (#19723)
Date: Thu, 20 Oct 2016 19:05:04 +0000
Message-ID: <19728.c255198432@nixpkgs.nixlore.dev>
In-Reply-To: <19728@nixpkgs.nixlore.dev>
References: <19728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19728#issuecomment-255198432
X-GitHub-Login: goetzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not convinced that this isn't a mess anymore..

Hence the idea of splitting this into different files I guess.

> Do we really have to keep all the old versions?

I'll let you guys fight that out. I'm not that well versed in enterprise usage of legacy packages.

> Also the header will likely rot very soon

Sadly that's probably true. It's also an indication for the fact that the file is still confusing to the point I had to actually add that to give someone a fast way to check how up to date the versions are.
