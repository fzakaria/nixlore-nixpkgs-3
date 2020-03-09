From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add lib.maintainer-groups
Date: Mon, 09 Mar 2020 23:57:12 +0000
Message-ID: <72125.rc390024322@nixpkgs.nixlore.dev>
In-Reply-To: <72125.rc390011315@nixpkgs.nixlore.dev>
References: <72125@nixpkgs.nixlore.dev> <72125.rc390011315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72125#discussion_r390024322
X-GitHub-Login: jtojnar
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

Relevant IRC discussion https://logs.nix.samueldr.com/nixos-dev/2020-03-09#1583795904-1583796772;
