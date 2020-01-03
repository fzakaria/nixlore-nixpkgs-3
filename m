From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package etesync-dav
Date: Fri, 03 Jan 2020 17:16:25 +0000
Message-ID: <76886.rc362888724@nixpkgs.nixlore.dev>
In-Reply-To: <76886@nixpkgs.nixlore.dev>
References: <76886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76886#discussion_r362888724
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7238,6 +7238,12 @@
> [...]
>      name = "Valérian Galliat";
>    };
> +  valodim = {
> +    email = "look@my.amazin.horse";
> +    github = "valodim";
> +    githubId = 27813;
> +    name = "Vincent Breitmoser";
> +  };

this should be a separate commit:

```
maintainers: add valodim
```
