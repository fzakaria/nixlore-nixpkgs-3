From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.networkx: 2.1 -> 2.2
Date: Sun, 28 Oct 2018 12:10:50 +0000
Message-ID: <49280.rc228746075@nixpkgs.nixlore.dev>
In-Reply-To: <49280.rc228741567@nixpkgs.nixlore.dev>
References: <49280@nixpkgs.nixlore.dev> <49280.rc228741567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49280#discussion_r228746075
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/networkx/default.nix b/pkgs/development/python-modules/networkx/default.nix
> @@ -7,12 +7,13 @@
>  
>  buildPythonPackage rec {
>    pname = "networkx";
> -  version = "2.1";
> +  # upgrade may break sage, please test the sage build or ping @timokau on upgrade

There are not *that* many that regularly break sage. And even if there are: I have to fix it after the upgrade anyways. Easier for everybody if it is tested and/or I get notified before the breakage happens.
