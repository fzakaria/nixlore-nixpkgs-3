From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homely: init at 0.15.3
Date: Fri, 26 Oct 2018 23:46:15 +0000
Message-ID: <49054.rc228690899@nixpkgs.nixlore.dev>
In-Reply-To: <49054.patch.d2b96b1028fd@nixpkgs.nixlore.dev>
References: <49054@nixpkgs.nixlore.dev> <49054.patch.d2b96b1028fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49054#discussion_r228690899
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/homely/default.nix b/pkgs/applications/misc/homely/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = with pythonPackages; [
> +    requests
> +    simplejson
> +    click
> +    pythondaemon
> +  ];
> +
> +  doCheck = false;

Also works with this removed
