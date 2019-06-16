From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.toggl-cli: init at 2.1.0 (and its dependencies)
Date: Sun, 16 Jun 2019 19:16:28 +0000
Message-ID: <63092.rc294096853@nixpkgs.nixlore.dev>
In-Reply-To: <63092.patch.63bb864b34cb@nixpkgs.nixlore.dev>
References: <63092@nixpkgs.nixlore.dev> <63092.patch.63bb864b34cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63092#discussion_r294096853
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/toggl-cli/default.nix b/pkgs/development/python-modules/toggl-cli/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "togglCli";
> +    inherit version;
> +    sha256 = "0iirvvb8772569v28d36bnryksm1qkkw48d48fw26j7ka01qq6mm";
> +  };
> +
> +  preConfigure = ''

```suggestion
  postPatch = ''
```
