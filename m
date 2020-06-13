From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zplugin:init at 2.3
Date: Sat, 13 Jun 2020 22:08:34 +0000
Message-ID: <73764.rc439772920@nixpkgs.nixlore.dev>
In-Reply-To: <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
References: <73764@nixpkgs.nixlore.dev> <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73764#discussion_r439772920
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5128,6 +5128,11 @@
>      githubId = 131844;
>      name = "Igor Pashev";
>    };
> +  pasqui23 = {
> +    email = "p3dimaria@hotmail.it";
> +    github = "pasqui23";
> +    githubId = 6931743;
> +  };

Please add your name.

Please make this into a separate commit:
```
maintainers: add <name>
```
