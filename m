From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: 4.0.3 -> 4.1.0
Date: Tue, 21 Jan 2020 19:54:42 +0000
Message-ID: <78056.rc369210898@nixpkgs.nixlore.dev>
In-Reply-To: <78056.rc368773486@nixpkgs.nixlore.dev>
References: <78056@nixpkgs.nixlore.dev> <78056.rc368773486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78056#discussion_r369210898
X-GitHub-Login: jonringer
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

just read it, resolving this in favor of your suggestion
