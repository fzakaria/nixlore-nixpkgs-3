From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.macpack: init at 1.0.3
Date: Thu, 12 Apr 2018 05:56:06 +0000
Message-ID: <38807.rc180971574@nixpkgs.nixlore.dev>
In-Reply-To: <38807.patch.edc64d6246e4@nixpkgs.nixlore.dev>
References: <38807@nixpkgs.nixlore.dev> <38807.patch.edc64d6246e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38807#discussion_r180971574
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/macpack/default.nix b/pkgs/development/python-modules/macpack/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Makes a macOS binary redistributable by searching the dependency tree and copying/patching non-system libraries.";
> +    license = stdenv.lib.licenses.mit;
> +  };

Homepage?
