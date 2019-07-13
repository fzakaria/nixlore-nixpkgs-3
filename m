From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sat, 13 Jul 2019 16:21:44 +0000
Message-ID: <64705.rc303210720@nixpkgs.nixlore.dev>
In-Reply-To: <64705.rc303210247@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev> <64705.rc303210247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#discussion_r303210720
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdf/default.nix b/pkgs/development/python-modules/vdf/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "ValvePython";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "19xqjq2159w2l9vaxlkickvy3zksp9ssdkvbfcfggxz31miwp1zr";
> +  };
> +
> +  checkInputs = [ mock ];
> +  doCheck = true;

Yep, it looks like it is.
