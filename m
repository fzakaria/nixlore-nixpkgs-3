From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add grip python package
Date: Wed, 28 Sep 2016 19:44:28 +0000
Message-ID: <19019.rc81001203@nixpkgs.nixlore.dev>
In-Reply-To: <19019.rc80855831@nixpkgs.nixlore.dev>
References: <19019@nixpkgs.nixlore.dev> <19019.rc80855831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19019#discussion_r81001203
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6861,6 +6861,27 @@ in modules // {
>      };
>    };
>  
> +  grip = buildPythonPackage rec {
> +    version = "4.3.2";
> +    name = "grip-${version}";
> +
> +    src = pkgs.fetchFromGitHub {

Done.
