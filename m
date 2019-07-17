From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 17:07:10 +0000
Message-ID: <64989.rc304544930@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.adfa7bd59f10@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.adfa7bd59f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r304544930
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/property-manager/default.nix b/pkgs/development/python-modules/property-manager/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  propagatedBuildInputs = [ coloredlogs humanfriendly verboselogs ];
> +  checkInputs = [ pytest pytestcov ];
> +
> +  meta = with lib; {
> +    description = "Useful property variants for Python programming";
> +    homepage = https://github.com/xolox/python-property-manager;
> +    license = lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
