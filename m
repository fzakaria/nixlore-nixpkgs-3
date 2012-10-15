From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ZFS in kernel support.
Date: Mon, 15 Oct 2012 17:26:39 +0000
Message-ID: <145.c9453672@nixpkgs.nixlore.dev>
In-Reply-To: <145@nixpkgs.nixlore.dev>
References: <145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145#issuecomment-9453672
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Oct 15, 2012 at 7:21 PM, Richard Yao notifications@github.comwrote:

> That involves something known as a GPL exported symbol. ZFS does not use
> any of these. Nvidia wanted to use one and requested that the GPL
> restriction be removed. Alan Cox did not like that.
> 
> Right, but then he warned them that even if that symbol would be exported
> non-GPL, using it from a proprietary module would still not be allowed as
> it counts as a derived work.

At least that's what I made of it. Perhaps he just meant to warn them that
if they would just go ahead and use it despite the GPL status of that
symbol.

 —

> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/145#issuecomment-9453462.
