From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinnwand: init at 1.1.0
Date: Wed, 27 May 2020 00:38:09 +0000
Message-ID: <88995.rc430781830@nixpkgs.nixlore.dev>
In-Reply-To: <88995.rc430777582@nixpkgs.nixlore.dev>
References: <88995@nixpkgs.nixlore.dev> <88995.rc430777582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88995#discussion_r430781830
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygments-better-html/default.nix b/pkgs/development/python-modules/pygments-better-html/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "028szd3k295yhz943bj19i4kx6f0pfh1fd2q14id0g84dl4i49dm";
> +  };
> +
> +  propagatedBuildInputs = [ pygments ];
> +
> +  # has no tests
> +  doCheck = false;
> +

Done.
