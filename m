From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grpcio-tools: init at 1.13.0
Date: Tue, 03 Jul 2018 20:27:06 +0000
Message-ID: <42939.rc199940209@nixpkgs.nixlore.dev>
In-Reply-To: <42939.patch.dd8bc360494f@nixpkgs.nixlore.dev>
References: <42939@nixpkgs.nixlore.dev> <42939.patch.dd8bc360494f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42939#discussion_r199940209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpcio-tools/default.nix b/pkgs/development/python-modules/grpcio-tools/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  propagatedBuildInputs = [ six protobuf grpc grpcio ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Package for gRPC Python tools";

"Protobuf code generator for gRPC"
