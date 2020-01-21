From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: 4.0.3 -> 4.1.0
Date: Tue, 21 Jan 2020 07:47:20 +0000
Message-ID: <78056.rc368849847@nixpkgs.nixlore.dev>
In-Reply-To: <78056.rc368773486@nixpkgs.nixlore.dev>
References: <78056@nixpkgs.nixlore.dev> <78056.rc368773486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78056#discussion_r368849847
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow/2.nix b/pkgs/development/python-modules/marshmallow/2.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "19yb2936ay2fc9aby4lyzscipf9gd9lk0zwjy7wm3b5j84pqj87f";
> +  };
> +
> +  propagatedBuildInputs = [ dateutil simplejson ];
> +
> +  doCheck = false;
> +}

It's better to apply the patch to platformio that I linked above.
