From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snippetpixie: init at 1.2.2
Date: Wed, 11 Dec 2019 10:32:33 +0000
Message-ID: <75472.rc356518088@nixpkgs.nixlore.dev>
In-Reply-To: <75472.patch.63d99ba566bd@nixpkgs.nixlore.dev>
References: <75472@nixpkgs.nixlore.dev> <75472.patch.63d99ba566bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75472#discussion_r356518088
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2862,6 +2862,12 @@
> [...]
>      name = "Ian Duncan";
>    };
> +  ianmjones = {
> +    email = "ian@ianmjones.com";
> +    github = "ianmjones";
> +    githubId = 4710;
> +    name = "Ian M. Jones";
> +  };

Could you add yourself to the mainatiner's list in a separate commit like?
```
maintainers: add ianmjones
```
