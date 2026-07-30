From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Thu, 30 Jul 2026 16:47:55 +0000
Message-ID: <537239.rc3684603410@nixpkgs.nixlore.dev>
In-Reply-To: <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r3684603410
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260730164755.v9QPs2iTxmt9rAu5IwFsd68aJ0HqGzG2jDB8gHiMAg4@z>

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,84 @@
> [...]
> +            default = null;
> +          };
> +        };
> +      };
> +
> +      default = { };
> +      description = ''
> +        Generates the system-wide config.toml file. Refer to

I think it's more valuable to describe *where* it's written than calling it a "system-wide config.toml file". It also gives you the opportunity to use the docs renderer's path rendering, e.g.:

```md
{file}`/etc/jj/config.toml`
```
