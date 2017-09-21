From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oslo-config: fix build
Date: Thu, 21 Sep 2017 11:24:21 +0000
Message-ID: <29602.rc140214536@nixpkgs.nixlore.dev>
In-Reply-To: <29602.rc140027143@nixpkgs.nixlore.dev>
References: <29602@nixpkgs.nixlore.dev> <29602.rc140027143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29602#discussion_r140214536
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18722,6 +18725,31 @@ in {
>        maintainer = maintainers.fridh;
>      };
>    };
> +  requestsexceptions = buildPythonPackage rec {

We want to move all packages out of this file to make maintenance easier. But it is a lot of labour work so it will take some time.
