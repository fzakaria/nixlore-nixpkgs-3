From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSMPythonTools: init at 0.2.6
Date: Thu, 20 Feb 2020 02:42:12 +0000
Message-ID: <80444.rc381687656@nixpkgs.nixlore.dev>
In-Reply-To: <80444.rc381058197@nixpkgs.nixlore.dev>
References: <80444@nixpkgs.nixlore.dev> <80444.rc381058197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80444#discussion_r381687656
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osmpythontools/default.nix b/pkgs/development/python-modules/osmpythontools/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    numpy
> +    pandas
> +    ujson
> +    xarray
> +  ];
> +
> +  patches = [ ./remove-unused-dependency.patch ];
> +

actually, this is an oversight, I sent a PR https://github.com/NixOS/nixpkgs/pull/80595 to fix this.
