From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: add rstudio shell.nix example
Date: Fri, 03 Nov 2017 14:47:20 +0000
Message-ID: <31192.rc148802312@nixpkgs.nixlore.dev>
In-Reply-To: <31192.patch.42b70ae5edcc@nixpkgs.nixlore.dev>
References: <31192@nixpkgs.nixlore.dev> <31192.patch.42b70ae5edcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31192#discussion_r148802312
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/README.md b/pkgs/development/r-modules/README.md
> @@ -79,6 +79,30 @@ environment, see `rstudioWrapper`, which functions similarly to
>  Then like above, `nix-env -f "<nixpkgs>" -iA rstudioEnv` will install
>  this into your user profile.
> 
> +Alternatively, if you would rather not polute your environement or want

I think the term "pollute" is inappropriate here. You don't pollute an environment by installing packages into it.
