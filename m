From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnooper: init at 0.3.0
Date: Fri, 26 Apr 2019 14:53:12 +0000
Message-ID: <60228.rc278983645@nixpkgs.nixlore.dev>
In-Reply-To: <60228.rc278896548@nixpkgs.nixlore.dev>
References: <60228@nixpkgs.nixlore.dev> <60228.rc278896548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60228#discussion_r278983645
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysnooper/default.nix b/pkgs/development/python-modules/pysnooper/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  doCheck = false;
> +  propagatedBuildInputs = [
> +    six
> +    future
> +    decorator
> +  ];
> +
> +  meta = with stdenv.lib; {

Ah.. now the python_toolbox is required argument, but should be ok now. Thanks.
