From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Fri, 19 Jul 2019 22:35:58 +0000
Message-ID: <64962.rc305544308@nixpkgs.nixlore.dev>
In-Reply-To: <64962.patch.6f40b1c93eb2@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.patch.6f40b1c93eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305544308
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
> @@ -1,30 +1,28 @@
> [...]
>      inherit pname version;
>      sha256 = "9419bc90ee6231590c4ae7acf1cf126cefbd0736942da7a6a1436946e80830e2";
>    };
>  
> -  doCheck = false;  # too much
> -
> -  buildInputs = [ mock tox pylint ];
> +  buildInputs = [ geographiclib ];

I've updated this locally, I will push it out once testing is done at ofborg.
