From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-vipaccess: init at 0.10.3
Date: Mon, 05 Aug 2019 19:11:29 +0000
Message-ID: <65570.rc310750809@nixpkgs.nixlore.dev>
In-Reply-To: <65570.rc310381104@nixpkgs.nixlore.dev>
References: <65570@nixpkgs.nixlore.dev> <65570.rc310381104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65570#discussion_r310750809
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-vipaccess/default.nix b/pkgs/development/python-modules/python-vipaccess/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    lxml
> +    oath
> +    pycryptodome
> +    requests
> +  ];
> +
> +  # requires a network connection
> +  doCheck = false;

Ah, thanks, I didn't know how to do that.  I shortened the `-k` argument to `-k not test_check_token`, though. Works on NixOS.
