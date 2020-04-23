From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cloudflare: init at 2.6.5
Date: Thu, 23 Apr 2020 12:57:32 +0000
Message-ID: <85773.rc413793120@nixpkgs.nixlore.dev>
In-Reply-To: <85773.rc413210548@nixpkgs.nixlore.dev>
References: <85773@nixpkgs.nixlore.dev> <85773.rc413210548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85773#discussion_r413793120
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    requests
> +    future
> +    pyyaml
> +    jsonlines
> +  ];
> +
> +  # no tests associated with package
> +  doCheck = false;

Fixed.
