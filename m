From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xaver.clang-format init at 1.9.0
Date: Tue, 31 Mar 2020 20:54:23 +0000
Message-ID: <83541.rc401208978@nixpkgs.nixlore.dev>
In-Reply-To: <83541.patch.23accc52305f@nixpkgs.nixlore.dev>
References: <83541@nixpkgs.nixlore.dev> <83541.patch.23accc52305f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83541#discussion_r401208978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8285,6 +8285,12 @@
> [...]
>      name = "Xavier Zwirtz";
>    };
> +  zeratax = {
> +    email = "mail@zera.tax";
> +    github = "ZerataX";
> +    githubId = 5024958;
> +    name = "Jona Abdinghoff";
> +  };

Please make this into a separate commit:
````
maintainers: add <name>
```
