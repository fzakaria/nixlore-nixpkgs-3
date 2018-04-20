From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nix-prefetch-github
Date: Fri, 20 Apr 2018 10:11:31 +0000
Message-ID: <39214.rc183006164@nixpkgs.nixlore.dev>
In-Reply-To: <39214.patch.aca3198c7008@nixpkgs.nixlore.dev>
References: <39214@nixpkgs.nixlore.dev> <39214.patch.aca3198c7008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39214#discussion_r183006164
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/effect/default.nix b/pkgs/development/python-modules/effect/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1q75w4magkqd8ggabhhzzxmxakpdnn0vdg7ygj89zdc9yl7561q6";
> +  };
> +  propagatedBuildInputs = [
> +    six
> +    attrs
> +  ];
> +  doCheck = false;

Why?
