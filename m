From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 19.09 zhf mark broken
Date: Mon, 07 Oct 2019 16:20:05 +0000
Message-ID: <70645.rc332112469@nixpkgs.nixlore.dev>
In-Reply-To: <70645.rc332101019@nixpkgs.nixlore.dev>
References: <70645@nixpkgs.nixlore.dev> <70645.rc332101019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70645#discussion_r332112469
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervisor/default.nix b/pkgs/development/python-modules/supervisor/default.nix
> @@ -22,5 +22,6 @@ buildPythonPackage rec {
>      homepage = http://supervisord.org/;
>      license = licenses.free; # http://www.repoze.org/LICENSE.txt
>      maintainers = with maintainers; [ zimbatm ];
> +    broken = true;

probably should backport @jonringer :+1:
