From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: init ephemeral_port_reserve at v1.1.0
Date: Tue, 24 Jul 2018 08:14:31 +0000
Message-ID: <44036.rc204662234@nixpkgs.nixlore.dev>
In-Reply-To: <44036.patch.fa5ac501c8f9@nixpkgs.nixlore.dev>
References: <44036@nixpkgs.nixlore.dev> <44036.patch.fa5ac501c8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44036#discussion_r204662234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ephemeral-port-reserve/default.nix b/pkgs/development/python-modules/ephemeral-port-reserve/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +    inherit pname version;
> +    sha256 = "28790de943c1bceaf33e0f29eda3533e91231e42e1da683eabc0ae8e2498d070";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    maintainers = with maintainers; [ jb55 ];
> +    platforms = platforms.unix;
> +    description = "Find an unused port, reliably";

`homepage` is missing
