From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 18 Oct 2017 12:18:10 +0000
Message-ID: <30429.rc145395939@nixpkgs.nixlore.dev>
In-Reply-To: <30429.r70188047@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev> <30429.r70188047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#discussion_r145395939
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/alot/default.nix b/pkgs/applications/networking/mailreaders/alot/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +        twisted
> +        python_magic
> +        configobj
> +        gpg
> +      ];
> +
> +    doCheck = false;
> +    postBuild= stdenv.lib.optionalString withManpage "make -C docs man";

space before =
