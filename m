From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnooper: init at 0.3.0
Date: Fri, 26 Apr 2019 14:53:49 +0000
Message-ID: <60228.rc278983897@nixpkgs.nixlore.dev>
In-Reply-To: <60228.rc278938907@nixpkgs.nixlore.dev>
References: <60228@nixpkgs.nixlore.dev> <60228.rc278938907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60228#discussion_r278983897
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python_toolbox/default.nix b/pkgs/development/python-modules/python_toolbox/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    docutils
> +    nose
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A collection of Python tools for various tasks";

I guess it's good enough now, considering even the project doesn't have something satisfactory.
