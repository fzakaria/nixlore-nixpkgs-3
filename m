From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Thu, 17 Oct 2019 00:18:09 +0000
Message-ID: <71248.rc335763892@nixpkgs.nixlore.dev>
In-Reply-To: <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r335763892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "0.9.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    format = "wheel";
> +    python = "py3";
> +    abi = "none";
> +    platform = "any";

this is the default, you can remove
```suggestion
```
