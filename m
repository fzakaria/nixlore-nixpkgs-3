From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valum: 0.3.15 -> 0.3.16
Date: Fri, 13 Sep 2019 14:24:33 +0000
Message-ID: <68623.rc324218183@nixpkgs.nixlore.dev>
In-Reply-To: <68623.rc324062660@nixpkgs.nixlore.dev>
References: <68623@nixpkgs.nixlore.dev> <68623.rc324062660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68623#discussion_r324218183
X-GitHub-Login: jonringer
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

if i got pinged I would have helped out with ZHF, guess it's unfortunate that all my packages build :(
