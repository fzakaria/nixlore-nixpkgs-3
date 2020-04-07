From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Tue, 07 Apr 2020 18:59:47 +0000
Message-ID: <78772.rc405042451@nixpkgs.nixlore.dev>
In-Reply-To: <78772.rc405008006@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.rc405008006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r405042451
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipyvue/default.nix b/pkgs/development/python-modules/ipyvue/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "01kp7d8iyz04d0m4njhv8rg72daqmgd93bdljwyffzxg71pwq92a";
> +  };
> +
> +  propagatedBuildInputs = [
> +    ipywidgets
> +  ];
> +
> +  doCheck = false;  # No tests in package or GitHub

done.
