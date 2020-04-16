From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upwork: init at 5.3.3-883
Date: Thu, 16 Apr 2020 19:33:13 +0000
Message-ID: <85396.rc409799920@nixpkgs.nixlore.dev>
In-Reply-To: <85396.patch.5bca1d4339d7@nixpkgs.nixlore.dev>
References: <85396@nixpkgs.nixlore.dev> <85396.patch.5bca1d4339d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85396#discussion_r409799920
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8431,6 +8431,12 @@
> [...]
>      name = "Elmar Athmer";
>    };
> +  zakkor = {
> +    email = "edward.dalbon@gmail.com";
> +    github = "zakkor";
> +    githubId = 6191421;
> +    name = "Edward d'Albon";
> +  };

Please make this into a separate commit:

```
maintainers: add zakkor
```
