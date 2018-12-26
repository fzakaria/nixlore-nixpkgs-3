From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pyro
Date: Wed, 26 Dec 2018 19:18:01 +0000
Message-ID: <52936.rc244037469@nixpkgs.nixlore.dev>
In-Reply-To: <52936.rc244033054@nixpkgs.nixlore.dev>
References: <52936@nixpkgs.nixlore.dev> <52936.rc244033054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52936#discussion_r244037469
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    python -c "import pyro.optim"
> +  '';
> +
> +  meta = {
> +    description = "A Python library for probabilistic modeling and inference";
> +    homepage = http://pyro.ai;
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

In this case it's the same as pytorch but I guess that's implicit in the dependency. Removed.
