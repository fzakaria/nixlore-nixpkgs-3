From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSMPythonTools: init at 0.2.6
Date: Thu, 20 Feb 2020 02:42:31 +0000
Message-ID: <80444.rc381687845@nixpkgs.nixlore.dev>
In-Reply-To: <80444.rc381677258@nixpkgs.nixlore.dev>
References: <80444@nixpkgs.nixlore.dev> <80444.rc381677258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80444#discussion_r381687845
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osmpythontools/default.nix b/pkgs/development/python-modules/osmpythontools/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    matplotlib
> +    numpy
> +    pandas
> +    ujson
> +    xarray
> +  ];
> +
> +  patches = [ ./remove-unused-dependency.patch ];

will eventually be fixed by https://github.com/NixOS/nixpkgs/pull/80595
