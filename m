From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nix-prefetch-github
Date: Fri, 20 Apr 2018 10:10:11 +0000
Message-ID: <39214.rc183005872@nixpkgs.nixlore.dev>
In-Reply-To: <39214.patch.aca3198c7008@nixpkgs.nixlore.dev>
References: <39214@nixpkgs.nixlore.dev> <39214.patch.aca3198c7008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39214#discussion_r183005872
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-prefetch-github/default.nix b/pkgs/build-support/nix-prefetch-github/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    attrs
> +    click
> +    effect
> +    jinja2
> +    requests
> +  ];
> +  meta = with lib; {
> +    description = "prefetch sources from github";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
