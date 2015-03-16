From: "wscott" <wscott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic: Refactor and fix SHA
Date: Mon, 16 Mar 2015 12:42:51 +0000
Message-ID: <6820.c81631689@nixpkgs.nixlore.dev>
In-Reply-To: <6820@nixpkgs.nixlore.dev>
References: <6820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6820#issuecomment-81631689
X-GitHub-Login: wscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah.  I put this on my list to look at today.
The maintainer of the package just had a baby and moved and has been
unavailable.  But there is a big backlog of pull requests.
I think there is a newer version we can try.   That or we just use the same
commit, but drop the tag name if that changed on us.

On Mon, Mar 16, 2015 at 7:47 AM, aszlig notifications@github.com wrote:

> @bjornfor https://github.com/bjornfor: Ah, sorry, I was the one
> suggesting him to use fetchFromGitHub without looking at this more
> closely. Actually, what has changed upstream was the tag name. So while
> fetchFromGitHub wouldn't have improved anything it would at least make it
> more readable IMO :-)
> 
> ## 
> 
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/6820#issuecomment-81601261.
