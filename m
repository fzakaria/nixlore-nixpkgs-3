From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.networkx: 2.1 -> 2.2
Date: Sun, 28 Oct 2018 09:46:04 +0000
Message-ID: <49280.rc228741567@nixpkgs.nixlore.dev>
In-Reply-To: <49280.patch.44f93708386a@nixpkgs.nixlore.dev>
References: <49280@nixpkgs.nixlore.dev> <49280.patch.44f93708386a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49280#discussion_r228741567
X-GitHub-Login: FRidh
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

there are a lot of packages that can break sage so I don't see much value in this comment
