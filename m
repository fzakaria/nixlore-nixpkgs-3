From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluidasserts: init at 20.1.22554
Date: Thu, 16 Jan 2020 06:41:19 +0000
Message-ID: <77787.rc367253243@nixpkgs.nixlore.dev>
In-Reply-To: <77787.patch.8f79b85c8f0f@nixpkgs.nixlore.dev>
References: <77787@nixpkgs.nixlore.dev> <77787.patch.8f79b85c8f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77787#discussion_r367253243
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fluidasserts/default.nix b/pkgs/development/python-modules/fluidasserts/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "fluidasserts";
> +  version = "20.1.21324";
> +  disabled = !isPy37;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    format = "setuptools";

this is the default
```suggestion
```
