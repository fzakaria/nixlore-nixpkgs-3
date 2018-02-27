From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Tue, 27 Feb 2018 17:07:07 +0000
Message-ID: <33903.rc170995753@nixpkgs.nixlore.dev>
In-Reply-To: <33903.rc169292527@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.rc169292527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r170995753
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-luarocks-packages.sh b/maintainers/scripts/update-luarocks-packages.sh
> @@ -0,0 +1,163 @@
> [...]
> +        # to a nixos luarock manifest
> +    else
> +        echo "$drv" | tee -a "$TMP_FILE"
> +    fi
> +}
> +
> +
> +declare -A pkg_list=(

done
