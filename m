From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.gym: init at 0.9.6
Date: Sun, 11 Nov 2018 09:44:39 +0000
Message-ID: <50221.rc232480927@nixpkgs.nixlore.dev>
In-Reply-To: <50221.patch.269b100180bb@nixpkgs.nixlore.dev>
References: <50221@nixpkgs.nixlore.dev> <50221.patch.269b100180bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50221#discussion_r232480927
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [
> +    numpy requests six pyglet scipy
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "The OpenAI Gym: A toolkit for developing and comparing your reinforcement learning agents.";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
