From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint: 1.0 -> 1.90
Date: Fri, 29 Nov 2019 17:58:29 +0000
Message-ID: <74656.rc352218110@nixpkgs.nixlore.dev>
In-Reply-To: <74656@nixpkgs.nixlore.dev>
References: <74656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74656#discussion_r352218110
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-thinkpad/default.nix b/pkgs/development/libraries/libfprint-thinkpad/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    libfprint-thinkpad =
> +      fetchFromGitHub {
> +        owner = "3v1n0";
> +        repo = "libfprint";
> +        rev = "2e2e3821717e9042e93a995bdbd3d00f2df0be9c";
> +        sha256 = "1vps1wrp7hskf13f7jrv0dwry2fcid76x2w463wplngp63cj7b3b";
> +      };
> +  }.${pname};

This doesn't need to be like this
```
src = fetchFromGitHub {..
```
