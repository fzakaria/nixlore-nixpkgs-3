From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gertty: init at 1.6.0
Date: Sun, 15 Mar 2020 22:34:42 +0000
Message-ID: <74998.rc392720128@nixpkgs.nixlore.dev>
In-Reply-To: <74998.patch.1b33b17d7427@nixpkgs.nixlore.dev>
References: <74998@nixpkgs.nixlore.dev> <74998.patch.1b33b17d7427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74998#discussion_r392720128
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1667,6 +1667,12 @@
> [...]
>      name = "Christoph-Simon Senjak";
>    };
> +  dav1d23 = {
> +    email = "petrodavi@gmail.com";
> +    github = "dav1d23";
> +    githubId = 10028479;
> +    name = "David Petroni";
> +  };

this should be a separate commit:

```
maitainers: add dav2d23
```
