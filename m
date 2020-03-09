From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add lib.maintainer-groups
Date: Mon, 09 Mar 2020 23:13:25 +0000
Message-ID: <72125.rc390011315@nixpkgs.nixlore.dev>
In-Reply-To: <72125.patch.10ac558ca10c@nixpkgs.nixlore.dev>
References: <72125@nixpkgs.nixlore.dev> <72125.patch.10ac558ca10c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72125#discussion_r390011315
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -0,0 +1,24 @@
> [...]
> +      members = [ maintainer1 maintainer2 ];
> +      scope = "Maintain foo packages.";
> +    };
> +
> +  where
> +
> +  - `members` is the list of maintainers belonging to the group,
> +  - `scope` describes the scope of the group.

```suggestion
  - `scope` describes the scope of the group,
  - `type` "interest-group" or  "business",
  - `membership` "open" or "closed"; to join a closed group, existing members must approve.
```
