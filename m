From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/create-azure.sh: run from anywhere
Date: Thu, 09 Jan 2020 20:47:55 +0000
Message-ID: <77394.rc364952575@nixpkgs.nixlore.dev>
In-Reply-To: <77394.patch.2aa00adf6c94@nixpkgs.nixlore.dev>
References: <77394@nixpkgs.nixlore.dev> <77394.patch.2aa00adf6c94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77394#discussion_r364952575
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/azure/create-azure.sh b/nixos/maintainers/scripts/azure/create-azure.sh
> @@ -1,6 +1,6 @@
> -#! /bin/sh -e
> +#! /bin/sh -ex

maybe add a `u`?
