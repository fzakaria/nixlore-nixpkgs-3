From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Tue, 16 Jun 2020 21:25:41 +0000
Message-ID: <85023.rc441151386@nixpkgs.nixlore.dev>
In-Reply-To: <85023.patch.a71acfeb0bab@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev> <85023.patch.a71acfeb0bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#discussion_r441151386
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debts/default.nix b/pkgs/development/python-modules/debts/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "09ee167c"; # no tags
> +    sha256 = "1a3smld9x0xjppim9jgxp0zi2j6r8919nfs2lp8d9cfkq0kvzlmm";
> +  };
> +
> +  propagatedBuildInputs = [ jinja2 ];
> +
> +  # for some reason tests only work if the module is properly installed
> +  doCheck = false;

Even more reason to just fetch it from pypi.
