From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Tue, 11 Sep 2018 03:21:51 +0000
Message-ID: <44657.rc216535112@nixpkgs.nixlore.dev>
In-Reply-To: <44657.patch.05890dda3db1@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev> <44657.patch.05890dda3db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#discussion_r216535112
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
> @@ -1,31 +1,62 @@
> [...]
> +
> +  meta = {
> +    description = "Lightweight pipelining: using Python functions as pipeline jobs";
> +    homepage = https://pythonhosted.org/joblib/;
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ costrouc ];
> +  };
> +}

This bracket is extra.
