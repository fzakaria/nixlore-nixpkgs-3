From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.toggl-cli: init at 2.1.0 (and its dependencies)
Date: Sun, 16 Jun 2019 19:16:03 +0000
Message-ID: <63092.rc294096844@nixpkgs.nixlore.dev>
In-Reply-To: <63092.patch.195935f62631@nixpkgs.nixlore.dev>
References: <63092@nixpkgs.nixlore.dev> <63092.patch.195935f62631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63092#discussion_r294096844
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readchar/default.nix b/pkgs/development/python-modules/readchar/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "readchar";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "magmax";
> +    repo = "python-${pname}";
> +    rev = "${version}";

```suggestion
    rev = version;
```
