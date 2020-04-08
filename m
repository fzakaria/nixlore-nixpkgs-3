From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dasm: init at 2.20.13
Date: Wed, 08 Apr 2020 20:06:39 +0000
Message-ID: <84739.rc405782362@nixpkgs.nixlore.dev>
In-Reply-To: <84739.patch.b416a1502632@nixpkgs.nixlore.dev>
References: <84739@nixpkgs.nixlore.dev> <84739.patch.b416a1502632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84739#discussion_r405782362
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3765,6 +3765,12 @@
>      githubId = 2396926;
>      name = "Justin Woo";
>    };
> +  jwatt = {
> +    email = "jwatt@broken.watch";
> +    github = "jjwatt";
> +    githubId = "2397327";

```suggestion
    githubId = 2397327;
```

Just to fall in line with the rest of the file ;)
