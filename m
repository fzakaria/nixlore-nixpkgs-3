From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add various Music Information Retrieval python libraries
Date: Wed, 18 Mar 2020 23:21:33 +0000
Message-ID: <82892.rc394693831@nixpkgs.nixlore.dev>
In-Reply-To: <82892.patch.c9c021d87b39@nixpkgs.nixlore.dev>
References: <82892@nixpkgs.nixlore.dev> <82892.patch.c9c021d87b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82892#discussion_r394693831
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3469,6 +3469,12 @@
> [...]
>      name = "Jonathan Mettes";
>    };
> +  jmorag = {
> +    email = "jm@josephmorag.com";
> +    github = "jmorag";
> +    githubId = 24941170;
> +    name = "Joseph Morag";
> +  };

should be a separate commit

```
maintainers: add jmorag
```
