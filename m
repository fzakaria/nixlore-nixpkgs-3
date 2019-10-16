From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.onnx: init at version 1.6.0
Date: Wed, 16 Oct 2019 04:28:59 +0000
Message-ID: <71211.rc335273474@nixpkgs.nixlore.dev>
In-Reply-To: <71211.patch.74d5c7aa312c@nixpkgs.nixlore.dev>
References: <71211@nixpkgs.nixlore.dev> <71211.patch.74d5c7aa312c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71211#discussion_r335273474
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  # The setup.py does all the configuration (running CMake)
> +  dontConfigure = true;
> +
> +  meta = {
> +    homepage    = http://onnx.ai;
> +    description = "Open Neural Network Exchange";
> +    license     = lib.licenses.mit;

do you mind adding yourself as a maintainer?
