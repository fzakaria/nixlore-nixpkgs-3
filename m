From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS: Make it possible to disable running resolvconf in an activation script.
Date: Sun, 05 Jul 2015 22:14:24 +0000
Message-ID: <8606.c118671207@nixpkgs.nixlore.dev>
In-Reply-To: <8606@nixpkgs.nixlore.dev>
References: <8606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8606#issuecomment-118671207
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also for merging this option. I think nixos should support other use
cases. I had similar problems when i was trying docker integration, because
nixos is quite monolithic and does not cover other awesome use cases that
would be very usefull for a lot of people.

On Sun, Jul 5, 2015 at 9:10 PM Ambroz Bizjak notifications@github.com
wrote:

> I have custom software that manages resolv.conf _without_ using
> resolvconv, and I don't see the benefit of modifying it to do that via
> resolvconf (other than working on distros where disabling resolvconf is a
> pain). If you don't wish to merge this please close the pull request.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8606#issuecomment-118652956.
