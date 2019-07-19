From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Fri, 19 Jul 2019 23:51:08 +0000
Message-ID: <64962.rc305555497@nixpkgs.nixlore.dev>
In-Reply-To: <64962.rc305224672@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.rc305224672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305555497
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -6,32 +6,22 @@
> [...]
> -  ];
> -
>    checkInputs = [
>      pytest
>      mock
> -#     Disable pytest_xdist tests for now, because our version seems to be too new.
> -#     pytest_xdist
> +    pytest_xdist

Trying it, looks promising so far.
