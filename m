From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/grafana:_add_provisioning_of_pre-configur?= =?utf-8?q?ed_Grafana_with_dashb=E2=80=A6?=
Date: Mon, 04 Feb 2019 21:34:39 +0000
Message-ID: <54561.rc253655111@nixpkgs.nixlore.dev>
In-Reply-To: <54561.patch.b3ae33c38445@nixpkgs.nixlore.dev>
References: <54561@nixpkgs.nixlore.dev> <54561.patch.b3ae33c38445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54561#discussion_r253655111
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1176,6 +1176,11 @@
>      github = "dje4321";
>      name = "Dje4321";
>    };
> +  dlifanov = {
> +    email = "dmitriy.lifanov1@gmail.com";
> +    github = "dlifanov";
> +    name = "Dmitriy Lifanov";
> +  };

You should put this change into a separate commit (so this PR has 2 commits)
