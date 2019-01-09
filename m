From: "HaoZeke" <HaoZeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 1.6.0 -> 1.11.2
Date: Wed, 09 Jan 2019 13:34:19 +0000
Message-ID: <53380.rc246382608@nixpkgs.nixlore.dev>
In-Reply-To: <53380.rc246342589@nixpkgs.nixlore.dev>
References: <53380@nixpkgs.nixlore.dev> <53380.rc246342589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53380#discussion_r246382608
X-GitHub-Login: HaoZeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -57,24 +49,25 @@ in newPython.pkgs.buildPythonApplication rec {
> [...]
> +    node-semver
>    ]);
>  
>    propagatedBuildInputs = with newPython.pkgs; [
>      requests fasteners pyyaml pyjwt colorama patch
>      bottle pluginbase six distro pylint node-semver
> -    future pygments mccabe deprecation
> +    future pygments mccabe deprecation tqdm

Removed.
