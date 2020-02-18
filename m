From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scan-build: init at 2.0.18
Date: Tue, 18 Feb 2020 00:08:35 +0000
Message-ID: <80374.rc380402995@nixpkgs.nixlore.dev>
In-Reply-To: <80374.patch.49cd2f0a8f2e@nixpkgs.nixlore.dev>
References: <80374@nixpkgs.nixlore.dev> <80374.patch.49cd2f0a8f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80374#discussion_r380402995
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4391,6 +4391,12 @@
> [...]
>      name = "Felix Richter";
>    };
> +  malo = {
> +    email = "mbourgon@gmail.com";
> +    github = "malob";
> +    githubId = 2914269;
> +    name = "Malo Bourgon";
> +  };

should be a separate commit:
```
maintainers: add malo
```
