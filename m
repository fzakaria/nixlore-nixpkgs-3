From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Wed, 13 Feb 2019 21:27:57 +0000
Message-ID: <55658.rc256596102@nixpkgs.nixlore.dev>
In-Reply-To: <55658.patch.22069991d04a@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev> <55658.patch.22069991d04a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#discussion_r256596102
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiolifx/default.nix b/pkgs/development/python-modules/aiolifx/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    inherit pname version;
> +    sha256 = "cf53c9faea6eee25a466e73eef1753b82a75c7497648149c19c15342df2678f2";
> +  };
> +
> +  # tests are not implemented
> +  doCheck = false;
> +
> +  disabled = !isPy3k

;
