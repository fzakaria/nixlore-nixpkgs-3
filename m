From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make fish easily configurable as a default shell
Date: Sun, 06 Dec 2015 18:18:03 +0000
Message-ID: <5331.c162334225@nixpkgs.nixlore.dev>
In-Reply-To: <5331@nixpkgs.nixlore.dev>
References: <5331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5331#issuecomment-162334225
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have any preference as to how it's done? I'm willing to do it, but
idk what I'm doing, really. If you want to gesture in some direction I'd be
happy to iterate through a few attempts.

On Sun, Dec 6, 2015, 08:11 gpyh notifications@github.com wrote:

> @therealpxc https://github.com/therealpxc Using the export function
> would make it accessible to the user, which she may not want. Plus, if the
> script one day uses a bash-specific feature, it would raise an error
> difficult to pin down.
> IMHO, we should just replicate fenv as a compatibility hook.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5331#issuecomment-162322899.
