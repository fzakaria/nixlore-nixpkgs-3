From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gif-for-cli: init and pythonPackages.x256: init at 0.0.3
Date: Sat, 15 Dec 2018 09:20:32 +0000
Message-ID: <52178.rc241943579@nixpkgs.nixlore.dev>
In-Reply-To: <52178.r185348521@nixpkgs.nixlore.dev>
References: <52178@nixpkgs.nixlore.dev> <52178.r185348521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52178#discussion_r241943579
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x256/default.nix b/pkgs/development/python-modules/x256/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "00g02b9a6jsl377xb5fmxvkjff3lalw21n430a4zalqyv76dnmgq";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Return the nearest xterm 256 color code for rgb inputs.";

https://nixos.org/nixos/manual/index.html#sec-nixos-tests
