From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Sun, 16 Jun 2019 08:07:32 +0000
Message-ID: <63007.rc294072764@nixpkgs.nixlore.dev>
In-Reply-To: <63007.patch.04b7c8f571bd@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev> <63007.patch.04b7c8f571bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#discussion_r294072764
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  buildInputs = [ pytest ];
> +  propagatedBuildInputs = [ coverage ];
> +  checkInputs = [ pytest ];
> +  checkPhase = ''
> +    pytest test
> +    '';

```suggestion
  '';
```
