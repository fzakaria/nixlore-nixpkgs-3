From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Wed, 19 Jun 2013 07:18:45 +0000
Message-ID: <649.c19666819@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-19666819
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Jun 18, 2013 at 11:30:41PM -0700, Evgeny Egorochkin wrote:

>    Is there a way to accomplish this without changing mesa derivation for
>    everyone?
> 
>    -
>    Reply to this email directly or view it on GitHub.

It seems that there is no more derivation of mesa 9.1.3 in all_packages.nix with glesv2 activated.
The was one for the previous version, so may be I did not understand well enough current mesa derivation.

May be the default mesa should be complete anyway ? I would be happy with any suggestion/recomandation/commit, as
I really would like to try wayland in production ...

Cheers,
Christophe
