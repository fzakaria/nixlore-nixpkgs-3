From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Dont use obsolete platform aliases
Date: Fri, 31 Aug 2018 06:10:10 +0000
Message-ID: <45820.r151268258@nixpkgs.nixlore.dev>
In-Reply-To: <45820@nixpkgs.nixlore.dev>
References: <45820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45820#pullrequestreview-151268258
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It's a pity always having to add something like `hostPlatform` when you don't know/use/care about cross-compilation, but I think it is a small cost for having such feature.

Reviewed-by: FRidh <FRidh@users.noreply.github.com>
