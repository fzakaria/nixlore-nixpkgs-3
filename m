From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmerfem: init at release-8.4
Date: Sat, 25 Apr 2020 18:52:43 +0000
Message-ID: <85962.rc415121205@nixpkgs.nixlore.dev>
In-Reply-To: <85962.patch.a265e70da68d@nixpkgs.nixlore.dev>
References: <85962@nixpkgs.nixlore.dev> <85962.patch.a265e70da68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85962#discussion_r415121205
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8247,6 +8247,12 @@
> [...]
>      name = "Mateusz Wykurz";
>    };
> +  wulfsta = {
> +    email = "wulfstawulfsta@gmail.com";
> +    github = "Wulfsta";
> +    githubId = 13378502;
> +    name = "Wulfsta";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
