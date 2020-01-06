From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.xmodem: init at 0.4.5
Date: Mon, 06 Jan 2020 08:32:22 +0000
Message-ID: <76924.rc363197933@nixpkgs.nixlore.dev>
In-Reply-To: <76924.patch.b656da1683bd@nixpkgs.nixlore.dev>
References: <76924@nixpkgs.nixlore.dev> <76924.patch.b656da1683bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76924#discussion_r363197933
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmodem/default.nix b/pkgs/development/python-modules/xmodem/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = version;
> +    sha256 = "0nz2gxwaq3ys1knpw6zlz3xrc3ziambcirg3fmp3nvzjdq8ma3h0";
> +  };
> +
> +  checkInputs = [ pytest which lrzsz ];
> +
> +  checkPhase = ''
> +  pytest

Nit
```suggestion
    pytest
```
