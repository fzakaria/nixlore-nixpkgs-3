From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cirq: init at 0.6.1
Date: Fri, 31 Jan 2020 20:48:50 +0000
Message-ID: <78779.rc373678838@nixpkgs.nixlore.dev>
In-Reply-To: <78779.rc373093653@nixpkgs.nixlore.dev>
References: <78779@nixpkgs.nixlore.dev> <78779.rc373093653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78779#discussion_r373678838
X-GitHub-Login: drewrisinger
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

Opened: https://github.com/quantumlib/Cirq/issues/2727
