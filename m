From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cbor2: init at 4.1.2
Date: Thu, 14 Mar 2019 10:32:57 +0000
Message-ID: <57507.rc265505720@nixpkgs.nixlore.dev>
In-Reply-To: <57507.patch.c495f56ba470@nixpkgs.nixlore.dev>
References: <57507@nixpkgs.nixlore.dev> <57507.patch.c495f56ba470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57507#discussion_r265505720
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cbor2/default.nix b/pkgs/development/python-modules/cbor2/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  checkPhase = "pytest";
> +
> +  meta = with stdenv.lib; {
> +    description = "Pure Python CBOR (de)serializer with extensive tag support";
> +    homepage = https://github.com/agronholm/cbor2;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [];

Don't you want to maintain this?
