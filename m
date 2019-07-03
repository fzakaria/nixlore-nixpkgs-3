From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lsb-release: Fix/replace with a custom Bash script
Date: Wed, 03 Jul 2019 20:36:00 +0000
Message-ID: <64258.rc300143881@nixpkgs.nixlore.dev>
In-Reply-To: <64258.rc300111851@nixpkgs.nixlore.dev>
References: <64258@nixpkgs.nixlore.dev> <64258.rc300111851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64258#discussion_r300143881
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lsb-release/lsb_release.sh b/pkgs/os-specific/linux/lsb-release/lsb_release.sh
> @@ -0,0 +1,144 @@
> [...]
> +  if [[ "$short" = "0" ]]; then
> +    printf "Codename:\t"
> +  fi
> +  echo $VERSION_CODENAME
> +fi
> +
> +# Success
> +exit 0

Right, forgot to remove that from the original Gist (probably made sense in some other context).
