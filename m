From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] junicode: update to 1.002 and correct license
Date: Sat, 04 Apr 2020 13:33:56 +0000
Message-ID: <82044.rc403470739@nixpkgs.nixlore.dev>
In-Reply-To: <82044.patch.b3b95adac9ec@nixpkgs.nixlore.dev>
References: <82044@nixpkgs.nixlore.dev> <82044.patch.b3b95adac9ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82044#discussion_r403470739
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3169,6 +3169,12 @@
> [...]
>      name = "Ivan Kozik";
>    };
> +  ivan-timokhin = {
> +    email = "nixpkgs@ivan.timokhin.name";
> +    name = "Ivan Timokhin";
> +    github = "ivan-timokhin";
> +    githubId = 9802104;
> +  };

This should be two commits:

```
maintainers: add ivan-timokhin
```

and

```
junicode: add ivan-timokhin to maintainers
```
You can change this with an interactive rebase (`git rebase -i`, mark this commit as edit, split it into two commits). If you need more help with this, feel free to ask.
