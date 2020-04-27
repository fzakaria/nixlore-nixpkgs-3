From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Mon, 27 Apr 2020 06:35:20 +0000
Message-ID: <85930.rc415547236@nixpkgs.nixlore.dev>
In-Reply-To: <85930.rc415479828@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.rc415479828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r415547236
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/create_deps.sh b/pkgs/development/dotnet-modules/python-language-server/create_deps.sh
> @@ -0,0 +1,29 @@
> +
> +# To use this script, clone the repo and set this variable to the checkout path:
> +CHECKOUT_PATH=/home/tom/tools/microsoft-python-language-server/
> +
> +######################################################
> +
> +SCRIPTDIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

It's what other similar scripts seem to do, such as `pkgs/applications/science/electronics/kicad/update.sh` and `pkgs/development/tools/purescript/spago/update.sh`. Really it's a "better safe than sorry" kind of situation, not something imperative that needs to be dealt with. Feel free to disregard!
