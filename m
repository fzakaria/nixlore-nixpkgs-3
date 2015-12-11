From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Fri, 11 Dec 2015 21:41:32 +0000
Message-ID: <11557.c164054146@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-164054146
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka

> I guess the simplest solution would be:
> - "Copyright (c) 2003-2015 Eelco Dolstra and the NixOS and nixpkgs authors (see AUTHORS file)"
> - add an AUTHORS file inited with the current contributors from git
> - add a bot to inform new contributors to add themselves to the list
> 
> Would this be "good enough" @silverhook ?

Personally, I still think that for the _`nixpks` repo_ it would be easier and better to have people write their copyright notices in just the files that they edited (since they are supposed to add their name in the `maintainers` field under `meta` anyway).

But, yes, what you propose with the `AUTHORS` file would be OK as well.

Regarding the question of re-licensing, CLA and CAA, as I already said, it’s an important question, but not that much for the `nixpgks` repo. That question might be a lot more relevant for the main `nix` repo though.

But
