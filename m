From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet: init at 1.10.5
Date: Sun, 08 Dec 2019 18:31:48 +0000
Message-ID: <74966.rc355205334@nixpkgs.nixlore.dev>
In-Reply-To: <74966.patch.280f602bbf18@nixpkgs.nixlore.dev>
References: <74966@nixpkgs.nixlore.dev> <74966.patch.280f602bbf18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74966#discussion_r355205334
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2490,6 +2490,12 @@
> [...]
>      name = "Haruka Akiyama";
>    };
> +  fuzen = {
> +    email = "me@fuzen.cafe";
> +    github = "fuzen-py";
> +    githubId = 17859309;
> +    name = "Fuzen";
> +  };

should be a separate commit

```
maintainers: add fuzen
```
