From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/create-azure.sh: run from anywhere
Date: Thu, 09 Jan 2020 20:48:43 +0000
Message-ID: <77394.rc364952891@nixpkgs.nixlore.dev>
In-Reply-To: <77394.rc364952575@nixpkgs.nixlore.dev>
References: <77394@nixpkgs.nixlore.dev> <77394.rc364952575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77394#discussion_r364952891
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/azure/create-azure.sh b/nixos/maintainers/scripts/azure/create-azure.sh
> @@ -1,6 +1,6 @@
> -#! /bin/sh -e
> +#! /bin/sh -ex

Oh this change was accidental, lol. But I’ll add a u anyway (and remove the x).
