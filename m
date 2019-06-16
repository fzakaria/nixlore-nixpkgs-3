From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.releases: init at 1.6.1
Date: Sun, 16 Jun 2019 20:28:21 +0000
Message-ID: <63237.rc294099019@nixpkgs.nixlore.dev>
In-Reply-To: <63237.patch.aa236f22dc35@nixpkgs.nixlore.dev>
References: <63237@nixpkgs.nixlore.dev> <63237.patch.aa236f22dc35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63237#discussion_r294099019
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/releases/default.nix b/pkgs/development/python-modules/releases/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0m6skhfdjmfgwn7f3dhzdwa6sxamy0fzbn319vf42b86mdik26vs";
> +  };
> +
> +  propagatedBuildInputs = [ semantic-version sphinx ];
> +
> +  # Use compatible sphinx versions
> +  prePatch = ''

```suggestion
  postPatch = ''
```
