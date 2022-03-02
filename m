From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Wed, 02 Mar 2022 15:05:09 +0000
Message-ID: <17126.c1057034496@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-1057034496
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status:

I can find `zoom-us` in:

- [ ] `nix-env -qa | grep zoom-us`
- [X] `nix search zoom-us`
- [X] https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=zoom-us
- [ ] [repology (`packages.json` export)](https://repology.org/projects/?search=zoom-us&maintainer=&category=&inrepo=nix_unstable&notinrepo=&repos=&families=&repos_newest=&families_newest=)

I think at this point it is clear that we _want_ to show which packages we have (even unfree), but it's just a lack of consistency in our tools, which leads to bad UX and unhappy users.

I just noticed that steam is not in our `packages.json`, so we are not listed in https://github.com/ValveSoftware/steam-for-linux/pull/7267#issuecomment-1056134570. This undermines the marketing efforts i do in social media to advertise that Gaming on NixOS (with Steam) is a viable option.

Please show the same list of packages in all these places!
