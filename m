From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Mon, 09 Feb 2015 10:06:54 +0000
Message-ID: <6227.c73484007@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73484007
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Given that we're generally talking about scripts, just patching the
scripts to switch /bin/sh to the actual shell would work, as it would have
in this case.

On Mon Feb 09 2015 at 10:57:24 AM Peter Simons notifications@github.com
wrote:

> @wmertens https://github.com/wmertens, based on what empirical data do
> you assert that "the fix is generally simple"?
> 
> I don't believe that generalization is valid, because the fix for handsy (
> utdemir/handsy@8bb651a
> https://github.com/utdemir/handsy/commit/8bb651a88d42e740b16d9bf5ab77fc4f6f32ddad),
> for example, certainly doesn't strike me as "easy".
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73482723.
