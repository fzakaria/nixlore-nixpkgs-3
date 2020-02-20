From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.googletrans: init at 2.4.0
Date: Thu, 20 Feb 2020 08:44:19 +0000
Message-ID: <80430.rc381854108@nixpkgs.nixlore.dev>
In-Reply-To: <80430.rc381761463@nixpkgs.nixlore.dev>
References: <80430@nixpkgs.nixlore.dev> <80430.rc381761463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80430#discussion_r381854108
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/googletrans/default.nix b/pkgs/development/python-modules/googletrans/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "1iack18jc1ahpl8axv06aah5by05ff5j653ad478f91awxp2lkmv";
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  doCheck = true;

Done
