From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Sun, 08 Feb 2015 12:58:00 +0000
Message-ID: <6227.c73409748@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73409748
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/usr/bin/env in nixos is solely for the user daily convenience, not for
being used in builds. Considering we want to also remove /bin/sh, I think
using /usr/bin/env back in builds is a step backwards.

On Sun, Feb 8, 2015 at 1:55 PM, Peter Simons notifications@github.com
wrote:

> IMHO it's silly that a perfectly portable shell script needs patching to
> run on NixOS. Especially considering the fact that the NixOS system _does_
> provide /usr/bin/env. The fact that build environments don't have this
> path is counter-intuitive to me.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73409654.

## 

NixOS Linux http://nixos.org
