From: "melsigl" <melsigl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Thu, 17 Oct 2019 21:18:30 +0000
Message-ID: <71248.rc336231705@nixpkgs.nixlore.dev>
In-Reply-To: <71248.rc336217123@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.rc336217123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r336231705
X-GitHub-Login: melsigl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +
> +  checkInputs = [
> +    pytest
> +    pytest-pylint
> +  ];
> +
> +  buildInputs = [

Should be indeed `buildInputs`.
