From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Brother MFC6490CW driver
Date: Tue, 23 Mar 2021 06:32:14 +0000
Message-ID: <84798.rc599302216@nixpkgs.nixlore.dev>
In-Reply-To: <84798.patch.93aeb2ac859f@nixpkgs.nixlore.dev>
References: <84798@nixpkgs.nixlore.dev> <84798.patch.93aeb2ac859f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84798#discussion_r599302216
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8420,4 +8420,10 @@
> [...]
>      githubId = 417981;
>    };
> +  syd = {
> +    name = "Tom Sydney Kerckhove";
> +    email = "syd@cs-syd.eu";
> +    github = "NorfairKing";
> +    githubId = 3521180;
> +  };

The new entries should not go to the end of maintainer-list.nix. Please put them in their respective place according to the alphabetic ordering.
