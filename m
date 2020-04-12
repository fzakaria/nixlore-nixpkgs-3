From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydra-check: init at 1.1.1
Date: Sun, 12 Apr 2020 17:57:06 +0000
Message-ID: <84917.rc407231965@nixpkgs.nixlore.dev>
In-Reply-To: <84917.patch.b02211cdc398@nixpkgs.nixlore.dev>
References: <84917@nixpkgs.nixlore.dev> <84917.patch.b02211cdc398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84917#discussion_r407231965
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydra-check/default.nix b/pkgs/development/python-modules/hydra-check/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "nix-community";
> +    repo = "hydra-check";
> +    rev = version;
> +    sha256 = "1dmsscsib8ckp496gsfqxmq8d35zs71n99xmziq9iprvy7n5clq2";
> +

```suggestion
```
Nit: extra whitespace here
