From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ws4py: add git to checkInputs
Date: Thu, 14 Sep 2017 11:18:51 +0000
Message-ID: <29360.rc138864228@nixpkgs.nixlore.dev>
In-Reply-To: <29360.rc138835879@nixpkgs.nixlore.dev>
References: <29360@nixpkgs.nixlore.dev> <29360.rc138835879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29360#discussion_r138864228
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ws4py/default.nix b/pkgs/development/python-modules/ws4py/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "0zr3254ky6r7q15l3dhdczfa8i723055zdkqssjifsgcwvirriks";
> +  };
> +
> +  checkInputs = [ pytest mock git ];
> +  propagatedBuildInputs = [ asyncio cherrypy gevent tornado ];
> +
> +  checkPhase = ''
> +    pytest test

Nevermind, both are available.
