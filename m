From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cirq: init at 0.6.1
Date: Thu, 30 Jan 2020 21:01:46 +0000
Message-ID: <78779.rc373191500@nixpkgs.nixlore.dev>
In-Reply-To: <78779.rc373093653@nixpkgs.nixlore.dev>
References: <78779@nixpkgs.nixlore.dev> <78779.rc373093653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78779#discussion_r373191500
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    pytestCheckHook
> +    pytest-benchmark
> +    ply
> +    pydot
> +    pyyaml
> +    pygraphviz
> +  ];
> +  # TODO: enable op_serializer_test. Error is type checking, for some reason wants bool instead of numpy.bool_. Not sure if protobuf or internal issue

Can you look into it? Maybe opening an issue upstream is still a good idea, they might have an idea what could be going wrong.
