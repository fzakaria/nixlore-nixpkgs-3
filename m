From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable most VM tests
Date: Thu, 13 Feb 2020 18:37:05 +0000
Message-ID: <80036.rc379045013@nixpkgs.nixlore.dev>
In-Reply-To: <80036.patch.2ea4427e3299@nixpkgs.nixlore.dev>
References: <80036@nixpkgs.nixlore.dev> <80036.patch.2ea4427e3299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80036#discussion_r379045013
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -21,298 +21,298 @@ let
> [...]
> -  kernel-latest = handleTest ./kernel-latest.nix {};
> +  #jackett = handleTest ./jackett.nix {};
> +  #jellyfin = handleTest ./jellyfin.nix {};
> +  #jenkins = handleTest ./jenkins.nix {};
> +  #kafka = handleTest ./kafka.nix {};
> +  #keepalived = handleTest ./keepalived.nix {};
> +  #kerberos = handleTest ./kerberos/default.nix {};
> +  #kernel-latest = handleTest ./kernel-latest.nix {};

we have the latest in the releases so I think that's not the best omission either, testing being omitted is fine though.
