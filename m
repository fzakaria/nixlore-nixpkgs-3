From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.caiman: init at 1.6.4
Date: Wed, 11 Dec 2019 08:17:43 +0000
Message-ID: <75482.rc356452683@nixpkgs.nixlore.dev>
In-Reply-To: <75482.patch.29c87f7580ec@nixpkgs.nixlore.dev>
References: <75482@nixpkgs.nixlore.dev> <75482.patch.29c87f7580ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75482#discussion_r356452683
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -100,6 +100,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>      fullName = ''BSD 3-clause "New" or "Revised" License'';
>    };
>  
> +  bsd3-lbnl = spdx {
> +    spdxId = "BSD-3-Clause-LBNL";
> +    fullName = ''Lawrence Berkeley National Labs BSD variant license'';
> +  };
> +

This should be a separate commit
