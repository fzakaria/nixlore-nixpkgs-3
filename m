From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Fri, 16 Nov 2018 13:14:20 +0000
Message-ID: <50328.rc234199146@nixpkgs.nixlore.dev>
In-Reply-To: <50328.patch.8023d67d210d@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.patch.8023d67d210d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r234199146
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flexmock/default.nix b/pkgs/development/python-modules/flexmock/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "fe95c8727f4db73dc8f2f7b4548bffe7992440a965fefd60da291abda5352c2b";
> +  };
> +
> +  buildInputs = [ nose pytest ];
> +
> +  meta = with lib; {
> +    homepage = https://flexmock.readthedocs.io/en/latest/;
> +    description = "flexmock is a testing library for Python.";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
