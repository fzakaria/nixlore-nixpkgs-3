From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grex: init at 1.0.0
Date: Sat, 15 Feb 2020 02:37:55 +0000
Message-ID: <76539.rc379711814@nixpkgs.nixlore.dev>
In-Reply-To: <76539.patch.acf33a36fbc7@nixpkgs.nixlore.dev>
References: <76539@nixpkgs.nixlore.dev> <76539.patch.acf33a36fbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76539#discussion_r379711814
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/grex/default.nix b/pkgs/tools/text/grex/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pemistahl";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "141bf7lhclpxdgjzvznq7ns4kplxbfkjq03rx91b95dch6c6bfl4";
> +  };
> +
> +  cargoSha256 = "1l6vwdib0wxag8hvsjhqmy2n0ri15qf9drnimppcg3qcpz3mlga0";

Rebase onto origin/master, then:

```suggestion
  cargoSha256 = "02chy973na34ncc648v5hfrh1l48qjpbnx3qnkdig7k4pz29ynyj";
```
