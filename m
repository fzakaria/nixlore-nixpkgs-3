From: "ptrhlm" <ptrhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ptvsd: init at 4.3.2
Date: Sun, 17 May 2020 23:42:35 +0000
Message-ID: <88005.rc426318397@nixpkgs.nixlore.dev>
In-Reply-To: <88005.patch.800cbee8aa89@nixpkgs.nixlore.dev>
References: <88005@nixpkgs.nixlore.dev> <88005.patch.800cbee8aa89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88005#discussion_r426318397
X-GitHub-Login: ptrhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ptvsd/default.nix b/pkgs/development/python-modules/ptvsd/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  checkInputs = [ pytest ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/Microsoft/ptvsd/";
> +    description = "An implementation of the Debug Adapter Protocol for Python";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ leungbk ];

Please add yourself to maintainers list: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix
