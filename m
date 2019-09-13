From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valum: 0.3.15 -> 0.3.16
Date: Fri, 13 Sep 2019 11:04:10 +0000
Message-ID: <68623.rc324142452@nixpkgs.nixlore.dev>
In-Reply-To: <68623.rc324062660@nixpkgs.nixlore.dev>
References: <68623@nixpkgs.nixlore.dev> <68623.rc324062660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68623#discussion_r324142452
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/valum/default.nix b/pkgs/development/web/valum/default.nix
> @@ -3,13 +3,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "valum-framework";
>      repo = "valum";
>      rev = "v${version}";
> -    sha256 = "1wk23aq5lxsqns58s4g9jrwx6wrk7k9hq9rg8jcs42rxn2pckaxw";
> +    sha256 = "15lnk91gykm60rv31x3r1swp2bhzl3gwp12mf39smzi4bmf7h38f";
>    };

@jonringer does anything in nixpkgs use this that would then need adjusting? I'm mostly just focusing on ZHF at the moment and don't want to get too distracted improving the quality of broken packages. A good number of the broken packages have been broken for some time, implying they are older and didn't adhere today what is today known as best practice... so I can see spending so much time improving packages that I lose out on time to actually breakfix more packages. The benefit of merely fixing a broken package is that I don't need to weigh compatibility or functionality considerations too much. If the package compiles (and doesn't introduce security concerns) generally we're in a better state than "it doesn't build and I don't know why".

I'd also like to specifically state that I always appreciate @jonringer and any input from you :smile: You are proposing a good change here, but I'm trying to blow through as many ZHF packages as I can during my lunch hour and after putting the kids to bed.

If anyone uses `valum` I hope they will step up and maintain this package as the original author is long gone, so this is currently an orphan package. Alternatively, if you tell me you've tested this and are reasonably sure it won't cause problems I'm happy to hit `Apply suggestion` as I always trust the good word of @jonringer :+1:
