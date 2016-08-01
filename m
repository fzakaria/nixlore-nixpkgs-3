From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we avoid issue & PR rot? (was: [Nix-dev] Too many open issues)
Date: Mon, 01 Aug 2016 08:41:28 +0000
Message-ID: <17407.c236522283@nixpkgs.nixlore.dev>
In-Reply-To: <17407@nixpkgs.nixlore.dev>
References: <17407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17407#issuecomment-236522283
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In terms of build/test time, sure the faster the better but if it
> > takes longer than an hour it shouldn't be a problem it will however
> > delay your responsiveness. But that is probably no different right
> > now.
> 
> As far as I understand, right there are not enough resources to build
> all the PRs with the rate they come in without judgement-based 
> aggregation (even if we consider only the throughput). 

Maybe we should focus on this technical problem separately?

Like making PR testing builds distributed, for example?
