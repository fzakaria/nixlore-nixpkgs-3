From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Thu, 21 Aug 2014 07:37:16 +0000
Message-ID: <2079.c52887868@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-52887868
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh I didn't think of that use case, neat!

Digital Ocean is a very cheap provider so having NixOS on there would be
awesome. I wonder if the kexec is required, a simple reboot should work as
well?

I also took the multiple btrfs subvols approach, and I keep my old Ubuntu
mounted to run not-yet-nixified software in a chroot.
On Aug 21, 2014 7:45 AM, "Roger Qiu" notifications@github.com wrote:

> This is such a cool idea.
> 
> Somebody managed to do this for CoreOS if that helps.
> 
> https://github.com/ibuildthecloud/coreos-on-do
> 
> It manages to "assimilate" DO's VM into a CoreOS instance using kexec.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-52880766.
