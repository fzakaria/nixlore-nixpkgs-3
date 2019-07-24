From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3.1 -> 9.4.0
Date: Wed, 24 Jul 2019 08:18:46 +0000
Message-ID: <65294.rc306683296@nixpkgs.nixlore.dev>
In-Reply-To: <65294.rc306647649@nixpkgs.nixlore.dev>
References: <65294@nixpkgs.nixlore.dev> <65294.rc306647649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65294#discussion_r306683296
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,64 +1,48 @@
> [...]
> -
> -  nativeBuildInputs = [ gettext ];
> -  pythonPath = (with python2Packages; [
> -    requests
> -  ]) ++ [ gettext ];
> -
> -  checkInputs = with python2Packages; [ pytest ];
> +  version = "9.4.0a";

Thanks again. I was looking for `nix-build --force` or something like that :smile:.
