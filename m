From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Wed, 04 Dec 2019 02:09:12 +0000
Message-ID: <74242.c561442846@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#issuecomment-561442846
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> actually, I think moving some of these things into other PRs may help on being able to review the changes in a timely manner, some of things that can be refactored to other PRs because they don't rely on other cinnamon packages:
> 
>     * add to maintainers list
> 
>     * xapp
> 
>     * cinnamon-old/cjs
> 
>     * cinnamon/cjs
> 
>     * cinnamon/muffin
> 
>     * cinnamon-control-center
> 
>     * cinnamon-menus
> 
>     * cinnamon-screen-saver'
> 
> 
> if i were to do a thorough review of this PR, it would be very difficult to adhere to CONTRIBUTING standards

It seems we established on https://github.com/NixOS/nixpkgs/pull/74242#issuecomment-558638693.
Though what you've suggested is much better though, it allows reviewers to review less in a sense.
(we've done that for deepin https://github.com/NixOS/nixpkgs/issues/59023, so things do actually get committed)
