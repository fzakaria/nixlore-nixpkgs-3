From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Mon, 27 Apr 2020 18:32:37 +0000
Message-ID: <85810.rc416052735@nixpkgs.nixlore.dev>
In-Reply-To: <85810.rc416019978@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.rc416019978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r416052735
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  preCheck = ''export PATH=${z3}/bin:$PATH'';
> +
> +  meta = with lib; {
> +    description = "Symbolic execution tool for analysis of smart contracts and binaries";
> +    homepage = "https://github.com/trailofbits/manticore";
> +    license = licenses.agpl3;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.arturcygan ];

I there a style guide regarding this? I might have missed that
