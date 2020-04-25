From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whsniff: init
Date: Sat, 25 Apr 2020 00:18:00 +0000
Message-ID: <85573.rc414930708@nixpkgs.nixlore.dev>
In-Reply-To: <85573.patch.770d9667d202@nixpkgs.nixlore.dev>
References: <85573@nixpkgs.nixlore.dev> <85573.patch.770d9667d202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85573#discussion_r414930708
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7102,6 +7102,12 @@
> [...]
>      name = "Serguei Narojnyi";
>    };
> +  snicket2100 = {
> +    email = "57048005+snicket2100@users.noreply.github.com";
> +    github = "snicket2100";
> +    githubId = 57048005;
> +    name = "snicket2100";
> +  };

Please make this into a separate commit:
````
maintainers: add <name>
```
