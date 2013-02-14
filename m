From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stabilizing the updates
Date: Thu, 14 Feb 2013 21:24:33 +0000
Message-ID: <314.c13579413@nixpkgs.nixlore.dev>
In-Reply-To: <314@nixpkgs.nixlore.dev>
References: <314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314#issuecomment-13579413
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Feb 14, 2013 at 12:56:20PM -0800, Vladimír Čunát wrote:

> Hello,
> is there anything in particular that prevents stdenv-updates from being merged into master? I scanned the list of failing packages and saw nothing serious in x86*.
> 
> We have the gcc-4.7 updates, and also x-updates start getting some interesting changes... I believe we should move on, if possible.
> 
> I see that the non-x86\* platforms are often broken... is there any easy way for us to test them (when we don't normally use them), or shall we keep them a bit broken (like now), or shall they have separate branch(es) that lag behind master a bit?

I think I'm a bit alone caring on non-x86 platforms. And I don't know how to
test them easily, without owning them. So, a branch lagging behind master is
reasonable, unless I test something on time trying not to delay updates.

So, go on, just announce your intentions to merge like you did, and then go on
if I'm silent on non-x86. :)
