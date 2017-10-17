From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Tue, 17 Oct 2017 09:43:25 +0000
Message-ID: <30473.rc145078919@nixpkgs.nixlore.dev>
In-Reply-To: <30473.patch.604aa24f853d@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev> <30473.patch.604aa24f853d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#discussion_r145078919
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1221,7 +1221,7 @@ in {
>    };
>  
>    batinfo = buildPythonPackage rec {
> -    version = "0.3";
> +    version = "-1.3";

This is not right; the version must start with a digit.
