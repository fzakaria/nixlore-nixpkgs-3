From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cirq: init at 0.6.1
Date: Thu, 30 Jan 2020 17:36:43 +0000
Message-ID: <78779.rc373092551@nixpkgs.nixlore.dev>
In-Reply-To: <78779.patch.74a0d4dc3cc2@nixpkgs.nixlore.dev>
References: <78779@nixpkgs.nixlore.dev> <78779.patch.74a0d4dc3cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78779#discussion_r373092551
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    google_api_python_client
> +    numpy
> +    matplotlib
> +    networkx
> +    pandas
> +    (pythonProtobuf.override { protobuf = protobuf; })

Why is this necessary?
