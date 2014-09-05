From: "christopherpoole" <christopherpoole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add the Geant4 Monte Carlo radiation transport toolkit and its Python bindings.
Date: Fri, 05 Sep 2014 10:10:20 +0000
Message-ID: <3963.c54607139@nixpkgs.nixlore.dev>
In-Reply-To: <3963@nixpkgs.nixlore.dev>
References: <3963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3963#issuecomment-54607139
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I didn't really consider option one; which is a more powerful
solution.

What I can do is resubmit a pull request including the latest version only,
ignoring older versions. As new versions are released I can update
accordingly. It is then up to the user if they seek older patches or
versions.

This pull request as is, is useful for me, however probably not for the
general case.
On 05/09/2014 7:21 pm, "Eelco Dolstra" notifications@github.com wrote:

> I don't think we should keep multiple versions around to make research
> results reproducible. If people require that, they should either:
> 
>    -
> 
>    Record the exact Nixpkgs version used (i.e. the Git commit hash). This
>    way you reproduce everything, including all dependencies.
>    -
> 
>    Make a private copy of the Geant Nix expression.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/3963#issuecomment-54602741.
