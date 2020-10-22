From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Thu, 22 Oct 2020 13:30:58 +0000
Message-ID: <85810.rc510163063@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r510163063
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "manticore";
> +  version = "0.3.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "trailofbits";
> +    repo = "manticore";
> +    rev = "4712491d379f1fa6c8faa2d38809877e31259f78";

```suggestion
    rev = version;
```
