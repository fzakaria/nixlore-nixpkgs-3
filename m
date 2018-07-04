From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackaes.grpcio-tools: init at 1.13.0
Date: Wed, 04 Jul 2018 17:02:45 +0000
Message-ID: <43022.rc200176192@nixpkgs.nixlore.dev>
In-Reply-To: <43022.rc200165327@nixpkgs.nixlore.dev>
References: <43022@nixpkgs.nixlore.dev> <43022.rc200165327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43022#discussion_r200176192
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpcio-tools/default.nix b/pkgs/development/python-modules/grpcio-tools/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "1ck6818kb4nb6skm9lqg492brqs7kfk65f4hh2c7h7c8pkbrpcw1";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  propagatedBuildInputs = [ grpc grpcio ];
> +
> +  doCheck = false;

done
