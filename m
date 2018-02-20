From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Python language server provider
Date: Tue, 20 Feb 2018 19:15:53 +0000
Message-ID: <31180.rc169428565@nixpkgs.nixlore.dev>
In-Reply-To: <31180@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180#discussion_r169428565
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/python-language-server/default.nix b/pkgs/servers/python-language-server/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pycodestyle
> +    pydocstyle
> +    pyflakes
> +    pluggy
> +    rope
> +  ] ++ stdenv.lib.optionals (pythonOlder "3.0") [ configparser ];
> +
> +  # Enabling tests require porting these extra packages

Which packages now?
