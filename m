From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csscompressor: init at 0.9.4
Date: Sun, 16 Apr 2017 11:43:45 +0000
Message-ID: <24946.rc111682886@nixpkgs.nixlore.dev>
In-Reply-To: <24946.patch.be147123f057@nixpkgs.nixlore.dev>
References: <24946@nixpkgs.nixlore.dev> <24946.patch.be147123f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24946#discussion_r111682886
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csscompressor.nix b/pkgs/development/python-modules/csscompressor.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  meta = {
> +    description = "A python port of YUI CSS Compressor";
> +    homepage = https://pypi.python.org/pypi/csscompressor;
> +    license = stdenv.lib.licenses.bsd3;
> +    maintainers = [stdenv.lib.maintainers.ahmedtd];
> +  };
> +};

This is a syntax error
