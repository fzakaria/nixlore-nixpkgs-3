From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Mon, 25 Feb 2019 22:42:22 +0000
Message-ID: <53422.rc260051604@nixpkgs.nixlore.dev>
In-Reply-To: <53422.rc245489712@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev> <53422.rc245489712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r260051604
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  preCheck = ''
> +    export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Python bindings for the snappy google library";
> +    homepage = "https://github.com/andrix/${pname}";

@worldofpeace: I agree. Re-added it.
