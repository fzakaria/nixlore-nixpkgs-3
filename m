From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-prompt: 1.0.4 -> 1.0.5
Date: Mon, 26 Nov 2018 18:52:29 +0000
Message-ID: <51070.rc236382046@nixpkgs.nixlore.dev>
In-Reply-To: <51070.patch.edd52b4fa5d5@nixpkgs.nixlore.dev>
References: <51070@nixpkgs.nixlore.dev> <51070.patch.edd52b4fa5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51070#discussion_r236382046
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kube-prompt/default.nix b/pkgs/development/tools/kube-prompt/default.nix
> @@ -11,7 +11,7 @@ buildGoPackage rec {
>      inherit rev;
>      owner = "c-bata";
>      repo = "kube-prompt";
> -    sha256 = "09c2kjsk8cl7qgxbr1s7qd9br5shf7gccxvbf7nyi6wjiass9yg5";
> +    sha256 = "1c1y0n1yxcaxvhlsj7b0wvhi934b5g0s1mi46hh5amb9j3dhgq1c";
>    };
>  
>    goDeps = ./deps.nix;

I think this needs to be regenerated since the `Gopkg.lock` changed during this release https://github.com/c-bata/kube-prompt/commit/eb06ef3efdc5ffa63696a944618b5df2a69be2c2
